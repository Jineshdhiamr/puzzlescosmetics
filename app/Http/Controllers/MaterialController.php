<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Material;
use Illuminate\Validation\Rule;
use Auth;

class MaterialController extends Controller
{
    public function index()
    {
        $lims_material_all = Material::orderBy('id', 'desc')->get();
        return view('material.index', compact('lims_material_all'));
    }

    public function store(Request $request)
    {
        $this->validate($request, [
            'name' => 'required|max:255|unique:materials,name',
        ]);

        $data = $request->all();
        $data['created_by'] = Auth::id();
        Material::create($data);
        return redirect('material')->with('message', 'Material created successfully');
    }

    public function edit($id)
    {
        $lims_material_data = Material::findOrFail($id);
        return $lims_material_data;
    }

    public function update(Request $request, $id)
    {
        $this->validate($request, [
            'name' => [
                'required',
                'max:255',
                Rule::unique('materials')->ignore($id),
            ],
        ]);

        $input = $request->all();
        $lims_material_data = Material::findOrFail($id);
        $lims_material_data->update($input);
        return redirect('material')->with('message', 'Material updated successfully');
    }

    public function destroy($id)
    {
        $lims_material_data = Material::findOrFail($id);
        $lims_material_data->delete();
        return redirect('material')->with('not_permitted', 'Material deleted successfully');
    }
}
