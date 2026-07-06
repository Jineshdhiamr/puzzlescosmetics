<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

class CreateSystemLogsTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {
        Schema::create('system_logs', function (Blueprint $table) {
            $table->increments('id');
            $table->date('log_date');
            $table->time('log_time');
            $table->string('user_name');
            $table->string('action_type');
            $table->string('module_name');
            $table->string('record_id')->nullable();
            $table->text('description')->nullable();
            $table->timestamps();
            
            // Indexes for performance per requirements
            $table->index('log_date');
            $table->index('user_name');
            $table->index('action_type');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::dropIfExists('system_logs');
    }
}
