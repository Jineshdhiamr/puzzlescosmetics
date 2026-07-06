@extends('layout.main')
@section('content')
@include('sale.modal_details')
<!-- this portion is for demo only -->
<!-- <style type="text/css">

  nav.navbar a.menu-btn {
    padding: 12 !important;
  }
  .color-switcher {
      background-color: #fff;
      border: 1px solid #e5e5e5;
      border-radius: 2px;
      padding: 10px;
      position: fixed;
      top: 150px;
      transition: all 0.4s ease 0s;
      width: 150px;
      z-index: 99999;
  }
  .hide-color-switcher {
      right: -150px;
  }
  .show-color-switcher {
      right: -1px;
  }
  .color-switcher a.switcher-button {
      background: #fff;
      border-top: #e5e5e5;
      border-right: #e5e5e5;
      border-bottom: #e5e5e5;
      border-left: #e5e5e5;
      border-style: solid solid solid solid;
      border-width: 1px 1px 1px 1px;
      border-radius: 2px;
      color: #161616;
      cursor: pointer;
      font-size: 22px;
      width: 45px;
      height: 45px;
      line-height: 43px;
      position: absolute;
      top: 24px;
      left: -44px;
      text-align: center;
  }
  .color-switcher a.switcher-button i {
    line-height: 40px
  }
  .color-switcher .color-switcher-title {
      color: #666;
      padding: 0px 0 8px;
  }
  .color-switcher .color-switcher-title:after {
      content: "";
      display: block;
      height: 1px;
      margin: 14px 0 0;
      position: relative;
      width: 20px;
  }
  .color-switcher .color-list a.color {
      cursor: pointer;
      display: inline-block;
      height: 30px;
      margin: 10px 0 0 1px;
      width: 28px;
  }
  .purple-theme {
      background-color: #7c5cc4;
  }
  .green-theme {
      background-color: #1abc9c;
  }
  .blue-theme {
      background-color: #3498db;
  }
  .dark-theme {
      background-color: #34495e;
  }
</style>
<div class="color-switcher hide-color-switcher">
    <a class="switcher-button"><i class="fa fa-cog fa-spin"></i></a>
    <h5>Theme</h5>
    <div class="color-list">
        <a class="color purple-theme" title="purple" data-color="default.css"></a>
        <a class="color green-theme" title="green" data-color="green.css"></a>
        <a class="color blue-theme" title="blue" data-color="blue.css"></a>
        <a class="color dark-theme" title="dark" data-color="dark.css"></a>
    </div>
</div> -->
@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif
@if(session()->has('message'))
  <div class="alert alert-success alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('message') }}</div>
@endif

@php
  $role = DB::table('roles')->find(Auth::user()->role_id);
  $profit_active = DB::table('permissions')
      ->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
      ->where([
        ['permissions.name', 'profit-index'],
        ['role_id', $role->id]
    ])->first();
  if($role->id == 1 || $role->id == 2)
    $profit_active = true;
@endphp

<style type="text/css">
    :root {
        --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --revenue-gradient: linear-gradient(135deg, #6366f1 0%, #a855f7 100%);
        --return-gradient: linear-gradient(135deg, #f59e0b 0%, #ef4444 100%);
        --purchase-gradient: linear-gradient(135deg, #10b981 0%, #059669 100%);
        --profit-gradient: linear-gradient(135deg, #3b82f6 0%, #2563eb 100%);
        --card-shadow: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
    }

    .dashboard-header {
        background: white;
        padding: 2rem;
        border-radius: 1rem;
        box-shadow: var-card-shadow;
        margin-bottom: 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        border: 1px solid #f1f5f9;
    }

    .welcome-text h3 {
        font-size: 1.8rem;
        font-weight: 800;
        color: #1e293b;
        margin: 0;
    }

    .welcome-text span {
        background: var(--primary-gradient);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .filter-toggle {
        background: #f1f5f9;
        padding: 0.4rem;
        border-radius: 0.75rem;
    }

    .filter-toggle .date-btn {
        border: none !important;
        border-radius: 0.5rem !important;
        padding: 0.5rem 1.2rem;
        font-weight: 600;
        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        color: #64748b;
        background: transparent;
    }

    .filter-toggle .date-btn.active {
        background: white !important;
        color: #4f46e5 !important;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    }

    .stat-card {
        position: relative;
        overflow: hidden;
        border-radius: 1.25rem;
        padding: 1.5rem;
        transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
        border: none;
        height: 100%;
        color: white;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }

    .stat-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 25px -5px rgba(0, 0, 0, 0.1), 0 10px 10px -5px rgba(0, 0, 0, 0.04);
    }

    .stat-card.revenue { background: var(--revenue-gradient); }
    .stat-card.return { background: var(--return-gradient); }
    .stat-card.purchase { background: var(--purchase-gradient); }
    .stat-card.profit { background: var(--profit-gradient); }

    .stat-card .icon-box {
        width: 48px;
        height: 48px;
        background: rgba(255, 255, 255, 0.2);
        backdrop-filter: blur(8px);
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        margin-bottom: 1rem;
    }

    .stat-card .icon-box i {
        font-size: 1.5rem;
        color: white;
    }

    .stat-card .stat-label {
        font-size: 0.875rem;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        opacity: 0.9;
    }

    .stat-card .stat-value {
        font-size: 2rem;
        font-weight: 800;
        margin-top: 0.5rem;
    }

    .stat-card .stat-progress {
        margin-top: 1rem;
        height: 6px;
        background: rgba(255, 255, 255, 0.2);
        border-radius: 3px;
        overflow: hidden;
    }

    .stat-card .stat-progress .bar {
        height: 100%;
        background: white;
        width: 70%;
    }

    .premium-card {
        border: none;
        border-radius: 1.25rem;
        box-shadow: var(--card-shadow);
        transition: all 0.3s ease;
        background: white;
    }

    .premium-card .card-header {
        background: transparent;
        border-bottom: 1px solid #f1f5f9;
        padding: 1.25rem 1.5rem;
    }

    .premium-card .card-header h4 {
        margin: 0;
        font-weight: 700;
        color: #1e293b;
        font-size: 1.1rem;
    }

    .premium-table thead th {
        background: #f8fafc;
        border-bottom: 2px solid #f1f5f9;
        color: #64748b;
        font-weight: 600;
        text-transform: uppercase;
        font-size: 0.75rem;
        letter-spacing: 0.05em;
        padding: 1rem 1.5rem;
    }

    .premium-table tbody td {
        padding: 1rem 1.5rem;
        vertical-align: middle;
        color: #334155;
        border-color: #f1f5f9;
    }

    .badge-soft-success { background: #dcfce7; color: #166534; }
    .badge-soft-danger { background: #fee2e2; color: #991b1b; }
    .badge-soft-warning { background: #fef3c7; color: #92400e; }

    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .stat-card, .premium-card, .dashboard-header {
        animation: fadeInUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards;
    }

    .col-lg-3:nth-child(1) .stat-card { animation-delay: 0.1s; }
    .col-lg-3:nth-child(2) .stat-card { animation-delay: 0.2s; }
    .col-lg-3:nth-child(3) .stat-card { animation-delay: 0.3s; }
    .col-lg-3:nth-child(4) .stat-card { animation-delay: 0.4s; }
    .col-md-7 .premium-card { animation-delay: 0.5s; }
    .col-md-5 .premium-card { animation-delay: 0.6s; }
</style>

<div class="container-fluid mt-4">
    <div class="dashboard-header">
        <div class="welcome-text">
            <h3>Welcome back, <span>{{Auth::user()->name}}</span> </h3>
            <p class="text-muted mb-0">Here's what's happening with your business today.</p>
        </div>
        <div class="filter-toggle btn-group">
            <button class="btn date-btn" data-start_date="{{date('Y-m-d')}}" data-end_date="{{date('Y-m-d')}}">Today</button>
            <button class="btn date-btn" data-start_date="{{date('Y-m-d', strtotime(' -7 day'))}}" data-end_date="{{date('Y-m-d')}}">7 Days</button>
            <button class="btn date-btn active" data-start_date="{{date('Y').'-'.date('m').'-'.'01'}}" data-end_date="{{date('Y-m-d')}}">Month</button>
            <button class="btn date-btn" data-start_date="{{date('Y').'-01'.'-01'}}" data-end_date="{{date('Y').'-12'.'-31'}}">Year</button>
        </div>
    </div>

    <!-- Counts Section -->
    <div class="row">
        @if($profit_active)
        <div class="col-lg-3 col-md-6 mb-4">
            <div class="stat-card revenue">
                <div class="icon-box"><i class="dripicons-graph-bar"></i></div>
                <div>
                    <div class="stat-label">Total Revenue</div>
                    <div class="stat-value revenue-data">{{number_format((float)$revenue, 0, '.', '')}}</div>
                </div>
                <div class="stat-progress"><div class="bar" style="width: 85%"></div></div>
            </div>
        </div>
        @endif

        <div class="col-lg-3 col-md-6 mb-4">
            <div class="stat-card return">
                <div class="icon-box"><i class="dripicons-return"></i></div>
                <div>
                    <div class="stat-label">Sale Return</div>
                    <div class="stat-value return-data">{{number_format((float)$return, 0, '.', '')}}</div>
                </div>
                <div class="stat-progress"><div class="bar" style="width: 45%"></div></div>
            </div>
        </div>

        <div class="col-lg-3 col-md-6 mb-4">
            <div class="stat-card purchase">
                <div class="icon-box"><i class="dripicons-media-loop"></i></div>
                <div>
                    <div class="stat-label">Purchase Return</div>
                    <div class="stat-value purchase_return-data">{{number_format((float)$purchase_return, 0, '.', '')}}</div>
                </div>
                <div class="stat-progress"><div class="bar" style="width: 60%"></div></div>
            </div>
        </div>

        @if($profit_active)
        <div class="col-lg-3 col-md-6 mb-4">
            <div class="stat-card profit">
                <div class="icon-box"><i class="dripicons-trophy"></i></div>
                <div>
                    <div class="stat-label">Total Profit</div>
                    <div class="stat-value profit-data">{{number_format((float)$profit, 0, '.', '')}}</div>
                </div>
                <div class="stat-progress"><div class="bar" style="width: 75%"></div></div>
            </div>
        </div>
        @endif
    </div>
</div>

<section class="dashboard-counts pt-0">
    <div class="container-fluid">
        <div class="row">
            @if($profit_active)
            <div class="col-md-7 mt-4">
              <div class="card premium-card">
                <div class="card-header d-flex align-items-center">
                  <h4>Cash Flow Analytics</h4>
                </div>
                <div class="card-body">
                  @php
                    if($general_setting->theme == 'default.css'){
                      $color = '#6366f1';
                      $color_rgba = 'rgba(99, 102, 241, 0.8)';
                    }
                    elseif($general_setting->theme == 'green.css'){
                        $color = '#10b981';
                        $color_rgba = 'rgba(16, 185, 129, 0.8)';
                    }
                    elseif($general_setting->theme == 'blue.css'){
                        $color = '#3b82f6';
                        $color_rgba = 'rgba(59, 130, 246, 0.8)';
                    }
                    elseif($general_setting->theme == 'dark.css'){
                        $color = '#1e293b';
                        $color_rgba = 'rgba(30, 41, 59, 0.8)';
                    }
                  @endphp
                  <canvas id="cashFlow" data-color = "{{$color}}" data-color_rgba = "{{$color_rgba}}" data-recieved = "{{json_encode($payment_recieved)}}" data-sent = "{{json_encode($payment_sent)}}" data-month = "{{json_encode($month)}}" data-label1="Payment Recieved" data-label2="Payment Sent"></canvas>
                </div>
              </div>
            </div>
            @endif
            @if($profit_active)
            <div class="col-md-5 mt-4">
              <div class="card premium-card">
                <div class="card-header d-flex justify-content-between align-items-center">
                  <h4>Transaction Overview</h4>
                </div>
                <div class="card-body">
                    <div class="pie-chart mb-2">
                        <canvas id="transactionChart" data-color = "{{$color}}" data-color_rgba = "{{$color_rgba}}" data-revenue={{$revenue}} data-purchase={{$purchase}} data-expense={{$expense}} data-label1="Purchase" data-label2="Revenue" data-label3="Expense" width="100" height="95"> </canvas>
                    </div>
                </div>
              </div>
            </div>
            @endif
          </div>
        </div>

        <div class="container-fluid">
          <div class="row">
            <div class="col-md-12 mt-4">
              <div class="card premium-card">
                <div class="card-header d-flex align-items-center">
                  <h4>Yearly Performance Report</h4>
                </div>
                <div class="card-body">
                  <canvas id="saleChart" data-sale_chart_value = "{{json_encode($yearly_sale_amount)}}" data-purchase_chart_value = "{{json_encode($yearly_purchase_amount)}}" data-label1="Purchased Amount" data-label2="Sold Amount"></canvas>
                </div>
              </div>
            </div>
            <div class="col-md-7 mt-4">
              <div class="card premium-card">
                <div class="card-header d-flex justify-content-between align-items-center">
                  <h4>Recent Transactions</h4>
                  <div class="right-column">
                    <span class="badge badge-soft-success">Latest 5</span>
                  </div>
                </div>
                <ul class="nav nav-tabs border-0 px-3 mt-2" role="tablist">
                  <li class="nav-item">
                    <a class="nav-link active border-0 font-weight-bold" href="#sale-latest" role="tab" data-toggle="tab">Sales</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link border-0 font-weight-bold" href="#purchase-latest" role="tab" data-toggle="tab">Purchases</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link border-0 font-weight-bold" href="#quotation-latest" role="tab" data-toggle="tab">Quotations</a>
                  </li>
                  <li class="nav-item">
                    <a class="nav-link border-0 font-weight-bold" href="#payment-latest" role="tab" data-toggle="tab">Payments</a>
                  </li>
                </ul>

                <div class="tab-content">
                  <div role="tabpanel" class="tab-pane fade show active" id="sale-latest">
                      <div class="table-responsive">
                        <table class="table premium-table">
                          <thead>
                            <tr>
                              <th>Date</th>
                              <th>Reference</th>
                              <th>Customer</th>
                              <th>Status</th>
                              <th>Total</th>
                            </tr>
                          </thead>
                          <tbody>
                            @foreach($recent_sale as $sale)
                            <?php $customer = DB::table('customers')->find($sale->customer_id); ?>
                            <tr>
                              <td>{{ date($general_setting->date_format, strtotime($sale->created_at->toDateString())) }}</td>
                              <td><a href="javascript:void(0)" class="view-sale-details text-primary font-weight-bold" data-id="{{$sale->id}}">{{$sale->reference_no}}</a></td>
                              <td>{{$customer->name}}</td>
                              @if($sale->sale_status == 1)
                              <td><span class="badge badge-soft-success">Completed</span></td>
                              @elseif($sale->sale_status == 2)
                              <td><span class="badge badge-soft-danger">Pending</span></td>
                              @else
                              <td><span class="badge badge-soft-warning">Draft</span></td>
                              @endif
                              <td class="font-weight-bold">{{number_format($sale->grand_total, 2)}}</td>
                            </tr>
                            @endforeach
                          </tbody>
                        </table>
                      </div>
                  </div>
                  <div role="tabpanel" class="tab-pane fade" id="purchase-latest">
                      <div class="table-responsive">
                        <table class="table premium-table">
                          <thead>
                            <tr>
                              <th>Date</th>
                              <th>Reference</th>
                              <th>Supplier</th>
                              <th>Status</th>
                              <th>Total</th>
                            </tr>
                          </thead>
                          <tbody>
                            @foreach($recent_purchase as $purchase)
                            <?php $supplier = DB::table('suppliers')->find($purchase->supplier_id); ?>
                            <tr>
                              <td>{{date($general_setting->date_format, strtotime($purchase->created_at->toDateString())) }}</td>
                              <td class="font-weight-bold text-dark">{{$purchase->reference_no}}</td>
                              <td>{{$supplier->name ?? 'N/A'}}</td>
                              @if($purchase->status == 1)
                              <td><span class="badge badge-soft-success">Received</span></td>
                              @elseif($purchase->status == 2)
                              <td><span class="badge badge-soft-success">Partial</span></td>
                              @elseif($purchase->status == 3)
                              <td><span class="badge badge-soft-danger">Pending</span></td>
                              @else
                              <td><span class="badge badge-soft-danger">Ordered</span></td>
                              @endif
                              <td class="font-weight-bold">{{number_format($purchase->grand_total, 2)}}</td>
                            </tr>
                            @endforeach
                          </tbody>
                        </table>
                      </div>
                  </div>
                  <div role="tabpanel" class="tab-pane fade" id="quotation-latest">
                      <div class="table-responsive">
                        <table class="table premium-table">
                          <thead>
                            <tr>
                              <th>Date</th>
                              <th>Reference</th>
                              <th>Customer</th>
                              <th>Status</th>
                              <th>Total</th>
                            </tr>
                          </thead>
                          <tbody>
                            @foreach($recent_quotation as $quotation)
                            <?php $customer = DB::table('customers')->find($quotation->customer_id); ?>
                            <tr>
                              <td>{{date($general_setting->date_format, strtotime($quotation->created_at->toDateString())) }}</td>
                              <td class="font-weight-bold text-dark">{{$quotation->reference_no}}</td>
                              <td>{{$customer->name}}</td>
                              @if($quotation->quotation_status == 1)
                              <td><span class="badge badge-soft-danger">Pending</span></td>
                              @else
                              <td><span class="badge badge-soft-success">Sent</span></td>
                              @endif
                              <td class="font-weight-bold">{{number_format($quotation->grand_total, 2)}}</td>
                            </tr>
                            @endforeach
                          </tbody>
                        </table>
                      </div>
                  </div>
                  <div role="tabpanel" class="tab-pane fade" id="payment-latest">
                      <div class="table-responsive">
                        <table class="table premium-table">
                          <thead>
                            <tr>
                              <th>Date</th>
                              <th>Reference</th>
                              <th>Amount</th>
                              <th>Method</th>
                            </tr>
                          </thead>
                          <tbody>
                            @foreach($recent_payment as $payment)
                            <tr>
                              <td>{{date($general_setting->date_format, strtotime($payment->created_at->toDateString())) }}</td>
                              <td class="font-weight-bold text-dark">{{$payment->payment_reference}}</td>
                              <td class="font-weight-bold text-success">{{number_format($payment->amount, 2)}}</td>
                              <td><span class="badge badge-light">{{$payment->paying_method}}</span></td>
                            </tr>
                            @endforeach
                          </tbody>
                        </table>
                      </div>
                  </div>
                </div>
              </div>
            </div>
            <div class="col-md-5 mt-4">
              <div class="card premium-card">
                <div class="card-header d-flex justify-content-between align-items-center">
                  <h4>Top Products ({{date('F')}})</h4>
                  <div class="right-column">
                    <span class="badge badge-soft-success">Top 5</span>
                  </div>
                </div>
                <div class="table-responsive">
                    <table class="table premium-table">
                      <thead>
                        <tr>
                          <th>SL</th>
                          <th>Product</th>
                          <th>Qty</th>
                        </tr>
                      </thead>
                      <tbody>
                        @foreach($best_selling_qty as $key=>$sale)
                        <?php $product = DB::table('products')->find($sale->product_id); ?>
                        <tr>
                          <td>{{$key + 1}}</td>
                          <td>
                            <div class="font-weight-bold text-dark">{{$product->name}}</div>
                            <small class="text-muted">{{$product->code}}</small>
                          </td>
                          <td class="font-weight-bold text-primary">{{$sale->sold_qty}}</td>
                        </tr>
                        @endforeach
                      </tbody>
                    </table>
                  </div>
              </div>
            </div>
          </div>
        </div>
      </section>
            <div class="col-md-6">
              <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                  <h4>{{'Best Seller'.' '.date('Y'). '('.'qty'.')'}}</h4>
                  <div class="right-column">
                    <div class="badge badge-primary">top 5</div>
                  </div>
                </div>
                <div class="table-responsive">
                    <table class="table">
                      <thead>
                        <tr>
                          <th>SL No</th>
                          <th>Product Details</th>
                          <th>qty</th>
                        </tr>
                      </thead>
                      <tbody>
                        @foreach($yearly_best_selling_qty as $key => $sale)
                        <?php $product = DB::table('products')->find($sale->product_id); ?>
                        <tr>
                          <td>{{$key + 1}}</td>
                          <td>{{$product->name}}<br>[{{$product->code}}]</td>
                          <td>{{$sale->sold_qty}}</td>
                        </tr>
                        @endforeach
                      </tbody>
                    </table>
                  </div>
              </div>
            </div>
            <div class="col-md-6">
              <div class="card">
                <div class="card-header d-flex justify-content-between align-items-center">
                  <h4>{{'Best Seller'.' '.date('Y') . '('.'price'.')'}}</h4>
                  <div class="right-column">
                    <div class="badge badge-primary">top 5</div>
                  </div>
                </div>
                <div class="table-responsive">
                    <table class="table">
                      <thead>
                        <tr>
                          <th>SL No</th>
                          <th>Product Details</th>
                          <th>grand total</th>
                        </tr>
                      </thead>
                      <tbody>
                        @foreach($yearly_best_selling_price as $key => $sale)
                        <?php $product = DB::table('products')->find($sale->product_id); ?>
                        <tr>
                          <td>{{$key + 1}}</td>
                          <td>{{$product->name}}<br>[{{$product->code}}]</td>
                          <td>{{number_format((float)$sale->total_price, 0, '.', '')}}</td>
                        </tr>
                        @endforeach
                      </tbody>
                    </table>
                  </div>
              </div>
            </div>
          </div>
        </div>
      </section>


@endsection

@push('scripts')
<script type="text/javascript">
    // Show and hide color-switcher
    $(".color-switcher .switcher-button").on('click', function() {
        $(".color-switcher").toggleClass("show-color-switcher", "hide-color-switcher", 300);
    });

    // Color Skins
    $('a.color').on('click', function() {
        /*var title = $(this).attr('title');
        $('#style-colors').attr('href', 'css/skin-' + title + '.css');
        return false;*/
        $.get('setting/general_setting/change-theme/' + $(this).data('color'), function(data) {
        });
        var style_link= $('#custom-style').attr('href').replace(/([^-]*)$/, $(this).data('color') );
        $('#custom-style').attr('href', style_link);
    });

    $(".date-btn").on("click", function() {
        $(".date-btn").removeClass("active");
        $(this).addClass("active");
        var start_date = $(this).data('start_date');
        var end_date = $(this).data('end_date');
        $.get('dashboard-filter/' + start_date + '/' + end_date, function(data) {
            dashboardFilter(data);
        });
    });

    function dashboardFilter(data){
        $('.revenue-data').hide();
        $('.revenue-data').html(parseFloat(data[0]).toFixed(2));
        $('.revenue-data').show(500);

        $('.return-data').hide();
        $('.return-data').html(parseFloat(data[1]).toFixed(2));
        $('.return-data').show(500);

        $('.profit-data').hide();
        $('.profit-data').html(parseFloat(data[2]).toFixed(2));
        $('.profit-data').show(500);

        $('.purchase_return-data').hide();
        $('.purchase_return-data').html(parseFloat(data[3]).toFixed(2));
        $('.purchase_return-data').show(500);
    }

    $(document).on('click', '.view-sale-details', function() {
        var id = $(this).attr('data-id');
        if(!id) return;
        
        $(this).css('opacity', '0.5');
        $.get("{{ url('sales/get_sale_data') }}/" + id, function(sale) {
            $('.view-sale-details').css('opacity', '1');
            saleDetails(sale);
        });
    });
</script>
@include('sale.sale_details_js')
@endpush
