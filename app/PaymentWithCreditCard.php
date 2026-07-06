<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class PaymentWithCreditCard extends Model
{
    use Auditable;
    protected $table = 'payment_with_credit_card';

    protected $fillable =[

        "payment_id", "customer_id", "customer_stripe_id", "charge_id"
    ];
}
