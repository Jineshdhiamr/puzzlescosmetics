<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Catalog extends Model
{
    use Auditable;
    use HasFactory;

    protected $fillable = [
        'name',
        'pdf_path',
        'created_by'
    ];

    public function items()
    {
        return $this->hasMany(CatalogItem::class);
    }

    public function creator()
    {
        return $this->belongsTo(User::class, 'created_by');
    }
}
