<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Product extends Model
{
    use Auditable;

    protected $fillable = [
        "name",
        "code",
        "type",
        "barcode_symbology",
        "brand_id",
        "category_id",
        "material_id",
        "unit_id",
        "purchase_unit_id",
        "sale_unit_id",
        "cost",
        "price",
        "qty",
        "alert_quantity",
        "promotion",
        "promotion_price",
        "starting_date",
        "last_date",
        "tax_id",
        "tax_method",
        "image",
        "file",
        "is_batch",
        "is_variant",
        "is_diffPrice",
        "is_imei",
        "featured",
        "product_list",
        "variant_list",
        "qty_list",
        "price_list",
        "product_details",
        "is_active",
        "hsn_code",
        "product_height"
    ];

    public function category()
    {
        return $this->belongsTo('App\Category');
    }

    public function material()
    {
        return $this->belongsTo('App\Material');
    }

    public function brand()
    {
        return $this->belongsTo('App\Brand');
    }

    public function unit()
    {
        return $this->belongsTo('App\Unit');
    }

    public function tax()
    {
        return $this->belongsTo('App\Tax');
    }

    public function variant()
    {
        return $this->belongsToMany('App\Variant', 'product_variants')->withPivot('id', 'item_code', 'additional_price');
    }

    public function scopeActiveStandard($query)
    {
        return $query->where([
            ['is_active', true],
            ['type', 'standard']
        ]);
    }

    public function scopeActiveFeatured($query)
    {
        return $query->where([
            ['is_active', true],
            ['featured', 1]
        ]);
    }
}
