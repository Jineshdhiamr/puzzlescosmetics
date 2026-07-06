<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class PaymentWithBank extends Model
{
    use Auditable;
    protected $table = 'payment_with_bank';

    protected $fillable =[

        "payment_id", "bank_ref_no"
    ];
}
