<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Expense extends Model
{
    use Auditable;
    protected $fillable = [
        "reference_no",
        "expense_category_id",
        "warehouse_id",
        "account_id",
        "user_id",
        "cash_register_id",
        "party_name",
        "amount",
        "note",
        "document",
        "created_at"
    ];

    public function warehouse()
    {
        return $this->belongsTo('App\Warehouse');
    }

    public function expenseCategory()
    {
        return $this->belongsTo('App\ExpenseCategory');
    }
}
