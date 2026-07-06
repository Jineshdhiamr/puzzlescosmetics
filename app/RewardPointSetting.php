<?php

namespace App;

use Illuminate\Database\Eloquent\Model;

use App\Traits\Auditable;

class RewardPointSetting extends Model
{
    use Auditable;
    protected $fillable = ["per_point_amount", "minimum_amount", "duration", "type", "is_active"];
}
