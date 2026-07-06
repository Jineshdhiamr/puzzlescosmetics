<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class Payroll extends Model
{
    use Auditable;
    protected $fillable =[
        "reference_no", "employee_id", "account_id", "user_id",
        "amount", "paying_method", "payment_date", "note"
    ];

    public function employee()
    {
    	return $this->belongsTo('App\Employee');
    }
}
