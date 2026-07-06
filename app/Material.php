<?php

namespace App;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Material extends Model
{
    use Auditable;
    use HasFactory;

    protected $fillable = ['name', 'created_by'];

    public function products()
    {
        // Assuming products will have a material_id if linked directly, 
        // or via a pivot table if many-to-many. 
        // For now, based on the plan, materials are a filter criteria.
        // We might need to add material_id to products table later or use a pivot.
        // The prompt says "Data fetched from Material Module" for filter.
        // It implies products will be linked to materials.
        // I'll add this relationship later if needed after checking Product model.
        return $this->hasMany(Product::class);
    }
}
