<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class ProductBatch extends Model
{
    use Auditable;
    protected $fillable = ["product_id", "batch_no", "expired_date", "qty"];
}
