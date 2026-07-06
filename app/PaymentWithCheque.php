<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class PaymentWithCheque extends Model
{
    use Auditable;
    protected $table = 'payment_with_cheque';

    protected $fillable =[

        "payment_id", "cheque_no"
    ];
}
