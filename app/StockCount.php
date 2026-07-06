<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class StockCount extends Model
{
    use Auditable;
    protected $table = 'stock_counts';
    protected $fillable =[
        "reference_no", "warehouse_id", "brand_id", "category_id", "user_id", "type", "initial_file", "final_file", "note", "is_adjusted"
    ];
}
