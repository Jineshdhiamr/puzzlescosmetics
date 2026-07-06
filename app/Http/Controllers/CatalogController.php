<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Product;
use App\Category;
use App\Material;
use App\Catalog;
use App\CatalogItem;
use App\CartItem;
use DB;
use Auth;
use PDF;

class CatalogController extends Controller
{
    public function index()
    {
        $lims_catalog_all = Catalog::orderBy('id', 'desc')->get();
        return view('catalog.index', compact('lims_catalog_all'));
    }

    public function create()
    {
        $lims_category_list = Category::where('is_active', true)->get();
        $lims_material_list = Material::all();
        return view('catalog.create', compact('lims_category_list', 'lims_material_list'));
    }

    public function filterProducts(Request $request)
    {
        $query = Product::where('is_active', true);

        if ($request->name_or_code) {
            $query->where(function ($q) use ($request) {
                $q->where('name', 'like', '%' . $request->name_or_code . '%')
                  ->orWhere('code', 'like', '%' . $request->name_or_code . '%');
            });
        }
        if ($request->min_price) {
            $query->where('price', '>=', $request->min_price);
        }
        if ($request->max_price) {
            $query->where('price', '<=', $request->max_price);
        }
        if ($request->category_ids) {
            $query->whereIn('category_id', $request->category_ids);
        }
        if ($request->material_ids) {
            $query->whereIn('material_id', $request->material_ids);
        }
        if ($request->min_qty) {
            $query->where('qty', '>=', $request->min_qty);
        }
        if ($request->max_qty) {
            $query->where('qty', '<=', $request->max_qty);
        }

        $products = $query->with('category')->get();

        return response()->json($products);
    }

    public function addToCart(Request $request)
    {
        $product_ids = $request->product_ids;
        $user_id = Auth::id();
        $session_id = session()->getId();

        foreach ($product_ids as $product_id) {
            $product = Product::find($product_id);
            if ($product) {
                CartItem::updateOrCreate(
                    [
                        'user_id' => $user_id,
                        'product_id' => $product_id,
                        'session_id' => $session_id
                    ],
                    [
                        'mrp' => $product->price
                    ]
                );
            }
        }

        return response()->json(['message' => 'Products added to cart successfully']);
    }

    public function viewCart()
    {
        $lims_cart_items = CartItem::where('user_id', Auth::id())
            ->where('session_id', session()->getId())
            ->with('product')
            ->get();
        return view('catalog.cart', compact('lims_cart_items'));
    }

    public function removeFromCart($id)
    {
        CartItem::destroy($id);
        return back()->with('message', 'Item removed from cart');
    }

    public function emptyCart()
    {
        CartItem::where('user_id', Auth::id())
            ->where('session_id', session()->getId())
            ->delete();
        return redirect()->route('catalog.cart')->with('message', 'Cart cleared successfully');
    }

    public function updateCartMRP(Request $request)
    {
        $cart_item = CartItem::find($request->id);
        if ($cart_item) {
            $cart_item->mrp = $request->mrp;
            $cart_item->save();
            return response()->json(['message' => 'MRP updated successfully']);
        }
        return response()->json(['message' => 'Item not found'], 404);
    }

    public function updateCartRotation(Request $request)
    {
        $cart_item = CartItem::find($request->id);
        if ($cart_item) {
            $cart_item->rotation = $request->rotation;
            $cart_item->save();
            return response()->json(['message' => 'Rotation updated successfully']);
        }
        return response()->json(['message' => 'Item not found'], 404);
    }

    public function store(Request $request)
    {
        $request->validate([
            'name' => 'required|unique:catalogs,name'
        ]);

        $cart_items = CartItem::where('user_id', Auth::id())
            ->where('session_id', session()->getId())
            ->with('product')
            ->get();

        if ($cart_items->count() == 0) {
            return back()->with('not_permitted', 'Cart is empty');
        }

        $catalog = new Catalog();
        $catalog->name = $request->name;
        $catalog->created_by = Auth::id();
        $catalog->save();

        foreach ($cart_items as $item) {
            $catalog_item = new CatalogItem();
            $catalog_item->catalog_id = $catalog->id;
            $catalog_item->product_id = $item->product_id;
            $catalog_item->mrp = $item->mrp;
            $catalog_item->rotation = $item->rotation;
            $catalog_item->save();
        }

        // Generate PDF path (optional: can generate on the fly or save)
        // For now, let's just save the catalog and clear the cart.
        CartItem::where('user_id', Auth::id())
            ->where('session_id', session()->getId())
            ->delete();

        return redirect()->route('catalog.index')->with('message', 'Catalog created successfully');
    }

    public function downloadPdf($id)
    {
        ini_set('memory_limit', '512M');
        $catalog = Catalog::with('items.product')->findOrFail($id);
        $general_setting = \App\GeneralSetting::latest()->first();
        
        $logo_base64 = null;
        if($general_setting->site_logo) {
            $logo_path = base_path('public/logo/' . $general_setting->site_logo);
            if(file_exists($logo_path)) {
                $type = pathinfo($logo_path, PATHINFO_EXTENSION);
                $data = file_get_contents($logo_path);
                $logo_base64 = 'data:image/' . $type . ';base64,' . base64_encode($data);
            }
        }

        $data = [
            'catalog' => $catalog,
            'items' => $catalog->items,
            'date' => date('d-m-Y'),
            'created_by' => Auth::user()->name,
            'general_setting' => $general_setting,
            'logo_base64' => $logo_base64
        ];

        $pdf = PDF::loadView('catalog.pdf', $data);
        return $pdf->download($catalog->name . '.pdf');
    }

    public function generateTempPdf()
    {
        ini_set('memory_limit', '512M');
        $lims_cart_items = CartItem::where('user_id', Auth::id())
            ->where('session_id', session()->getId())
            ->with('product')
            ->get();

        if ($lims_cart_items->count() == 0) {
            return back()->with('not_permitted', 'Cart is empty');
        }

        $general_setting = \App\GeneralSetting::latest()->first();
        $logo_base64 = null;
        if($general_setting->site_logo) {
            $logo_path = base_path('public/logo/' . $general_setting->site_logo);
            if(file_exists($logo_path)) {
                $type = pathinfo($logo_path, PATHINFO_EXTENSION);
                $data = file_get_contents($logo_path);
                $logo_base64 = 'data:image/' . $type . ';base64,' . base64_encode($data);
            }
        }

        $data = [
            'catalog_name' => 'Product Catalog',
            'items' => $lims_cart_items,
            'date' => date('d-m-Y'),
            'created_by' => Auth::user()->name,
            'general_setting' => $general_setting,
            'logo_base64' => $logo_base64
        ];

        $pdf = PDF::loadView('catalog.pdf', $data);
        return $pdf->download('temp_catalog.pdf');
    }

    public function destroy($id)
    {
        Catalog::destroy($id);
        return back()->with('message', 'Catalog deleted successfully');
    }
}
