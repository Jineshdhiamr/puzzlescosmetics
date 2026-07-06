<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class PaymentWithGiftCard extends Model
{
    use Auditable;
    protected $table = 'payment_with_gift_card';
    protected $fillable =[
        "payment_id", "gift_card_id"
    ];
}
