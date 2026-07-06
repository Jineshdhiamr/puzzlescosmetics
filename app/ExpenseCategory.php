<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class ExpenseCategory extends Model
{
    use Auditable;
    protected $fillable =[
        "code", "name", "is_active"  
    ];

    public function expense() {
    	return $this->hasMany('App\Expense');
    }
}
