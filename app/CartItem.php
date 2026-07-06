<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class CartItem extends Model
{
    use Auditable;
    use HasFactory;

    protected $fillable = [
        'user_id',
        'product_id',
        'mrp',
        'session_id',
        'rotation'
    ];

    public function product()
    {
        return $this->belongsTo(Product::class);
    }
}
