<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class CatalogItem extends Model
{
    use Auditable;
    use HasFactory;

    protected $fillable = [
        'catalog_id',
        'product_id',
        'mrp',
        'rotation'
    ];

    public function catalog()
    {
        return $this->belongsTo(Catalog::class);
    }

    public function product()
    {
        return $this->belongsTo(Product::class);
    }
}
