<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Purchase extends Model
{
    use Auditable;

    protected $fillable = [

        "reference_no",
        "user_id",
        "warehouse_id",
        "supplier_id",
        "item",
        "total_qty",
        "total_discount",
        "total_tax",
        "total_cost",
        "order_tax_rate",
        "order_tax",
        "order_discount",
        "shipping_cost",
        "grand_total",
        "paid_amount",
        "status",
        "payment_status",
        "document",
        "note",
        "created_at"
    ];

    public function supplier()
    {
        return $this->belongsTo('App\Supplier');
    }

    public function warehouse()
    {
        return $this->belongsTo('App\Warehouse');
    }
}
