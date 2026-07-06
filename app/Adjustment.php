<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Adjustment extends Model
{
    use Auditable;
    protected $fillable =[
        "reference_no", "warehouse_id", "document", "total_qty", "item", 
         "note"   
    ];
}
