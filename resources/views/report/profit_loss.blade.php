@extends('layout.main')
@section('content')

	@php
		$role = DB::table('roles')->find(Auth::user()->role_id);
		$profit_active = DB::table('permissions')
			->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
			->where([
				['permissions.name', 'profit-loss'],
				['role_id', $role->id]
			])->first();
		if ($role->id == 1)
			$profit_active = true;
	@endphp
	<section>
		<div class="container-fluid">
			<div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none;">
				<div class="card-header d-flex align-items-center mb-2 pb-0" style="border-bottom: none; background: transparent; padding: 20px 20px 0;">
					<h3 class="text-center w-100" style="font-weight: 700;">Summary Report</h3>
				</div>
				<div class="card-body" style="padding: 20px;">
					{!! Form::open(['route' => 'report.profitLoss', 'method' => 'post']) !!}
					<div class="row align-items-center justify-content-center mt-3 mb-3">
						<div class="col-md-6">
							<div class="form-group row mb-0 align-items-center justify-content-center">
								<label class="d-tc mt-2 mr-2" style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Choose Your Date</strong> &nbsp;</label>
								<div class="d-tc" style="flex: 1; max-width: 400px;">
									<div class="input-group">
										<input type="text" class="daterangepicker-field form-control" style="border-radius: 12px 0 0 12px;"
											value="{{$start_date}} To {{$end_date}}" required />
										<input type="hidden" name="start_date" value="{{$start_date}}" />
										<input type="hidden" name="end_date" value="{{$end_date}}" />
										<div class="input-group-append">
											<button class="btn btn-primary" type="submit" style="border-radius: 0 12px 12px 0; font-weight: 700; text-transform: uppercase;">Submit</button>
										</div>
									</div>
								</div>
							</div>
						</div>
					</div>
					{{Form::close()}}
				</div>
			</div>
		</div>
		<div class="container-fluid">
			<div class="row mt-4">
				<div class="col-md-12 mb-4">
					<h3 class="text-primary"><i class="fa fa-line-chart"></i> Profit / Loss Overview</h3>
				</div>
				<!-- Box 1: Profit / Loss (Basic) -->
				<div class="col-md-4">
					<div class="card shadow-sm border-0 h-100 mb-3 text-center" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04) !important;">
						<div class="card-header bg-white border-0 py-3" style="border-radius: 24px 24px 0 0;">
							<h4 class="mb-0 text-dark font-weight-bold" style="color: #7c5cc4 !important; font-weight: 700;">Profit / Loss</h4>
						</div>
						<div class="card-body">
							<p class="h5 mb-2">Sale: ₹ {{number_format((float) $sale[0]->grand_total, 0, '.', ',')}}</p>
							<p class="h5 mb-2">Product Cost: ₹ {{number_format((float) $product_cost, 0, '.', ',')}}</p>
							<hr>
							<p class="h4 font-weight-bold {{ ($sale[0]->grand_total - $product_cost) >= 0 ? 'text-success' : 'text-danger' }}">
								Profit: ₹ {{number_format((float) ($sale[0]->grand_total - $product_cost), 0, '.', ',') }}
							</p>
						</div>
					</div>
				</div>
				<!-- Box 2: Profit / Loss (Detailed) -->
				<div class="col-md-4">
					<div class="card shadow-sm border-0 h-100 mb-3 text-center" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04) !important;">
						<div class="card-header bg-white border-0 py-3" style="border-radius: 24px 24px 0 0;">
							<h4 class="mb-0 text-dark font-weight-bold" style="color: #7c5cc4 !important; font-weight: 700;">Profit / Loss</h4>
						</div>
						<div class="card-body">
							<p class="mb-2">Sale: ₹ {{number_format((float) $sale[0]->grand_total, 0, '.', ',')}}</p>
							<p class="mb-2">Product Cost: ₹ {{number_format((float) $product_cost, 0, '.', ',')}}</p>
							<p class="mb-2">Sale Return: ₹ {{number_format((float) $return[0]->grand_total, 0, '.', ',')}}</p>
							<p class="mb-2">Purchase Return: ₹ {{number_format((float) $purchase_return[0]->grand_total, 0, '.', ',')}}</p>
							<hr>
							@php $detailed_profit = $sale[0]->grand_total - $product_cost - $return[0]->grand_total + $purchase_return[0]->grand_total; @endphp
							<p class="h4 font-weight-bold {{ $detailed_profit >= 0 ? 'text-success' : 'text-danger' }}">
								Profit: ₹ {{number_format((float) $detailed_profit, 0, '.', ',') }}
							</p>
						</div>
					</div>
				</div>
				<!-- Box 3: Net Profit / Net Loss -->
				<div class="col-md-4">
					<div class="card shadow-sm border-0 h-100 mb-3 text-center bg-light" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04) !important;">
						<div class="card-header bg-transparent border-0 py-3" style="border-radius: 24px 24px 0 0;">
							<h4 class="mb-0 text-dark font-weight-bold" style="color: #7c5cc4 !important; font-weight: 700;">Net Profit / Net Loss</h4>
						</div>
						<div class="card-body">
							@php
								$net_profit = ($sale[0]->grand_total - $sale[0]->tax) - ($product_cost - $product_tax) - ($return[0]->grand_total - $return[0]->tax) + ($purchase_return[0]->grand_total - $purchase_return[0]->tax) - $expense;
							@endphp
							<div class="h2 mb-3 font-weight-bold {{ $net_profit >= 0 ? 'text-success' : 'text-danger' }}">
								₹ {{number_format((float) $net_profit, 0, '.', ',') }}
							</div>
							<p class="small text-muted mb-0" style="font-size: 0.7rem;">
								({{number_format((float)$sale[0]->grand_total, 0, '.', ',')}} - {{number_format((float)$sale[0]->tax, 0, '.', ',')}}) - ({{number_format((float)$product_cost, 0, '.', ',')}} - {{number_format((float)$product_tax, 0, '.', ',')}}) - ({{number_format((float)$return[0]->grand_total, 0, '.', ',')}} - {{number_format((float)$return[0]->tax, 0, '.', ',')}}) + ({{number_format((float)$purchase_return[0]->grand_total, 0, '.', ',')}} - {{number_format((float)$purchase_return[0]->tax, 0, '.', ',')}}) - ({{number_format((float)$expense, 0, '.', ',')}})
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="row mt-4">
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-heart"></i>
						<h3>Purchase</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $purchase[0]->grand_total, 0, '.', '') }}</span></p>
							<p class="mt-2">Purchase <span class="float-right">{{$total_purchase}}</span></p>
							<p class="mt-2">Paid <span
									class="float-right">{{number_format((float) $purchase[0]->paid_amount, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Tax <span
									class="float-right">{{number_format((float) $purchase[0]->tax, 0, '.', '')}}</span></p>
							<p class="mt-2">Discount <span
									class="float-right">{{number_format((float) $purchase[0]->discount, 0, '.', '')}}</span>
							</p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-shopping-cart"></i>
						<h3>Sale</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $sale[0]->grand_total, 0, '.', '') }}</span></p>
							<p class="mt-2">Sale <span class="float-right">{{$total_sale}}</span></p>
							<p class="mt-2">Paid <span
									class="float-right">{{number_format((float) $sale[0]->paid_amount, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Tax <span
									class="float-right">{{number_format((float) $sale[0]->tax, 0, '.', '')}}</span></p>
							<p class="mt-2">Discount <span
									class="float-right">{{number_format((float) $sale[0]->discount, 0, '.', '')}}</span></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-random "></i>
						<h3>Sale Return</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $return[0]->grand_total, 0, '.', '') }}</span></p>
							<p class="mt-2">Return <span class="float-right">{{$total_return}}</span></p>
							<p class="mt-2">Tax <span
									class="float-right">{{number_format((float) $return[0]->tax, 0, '.', '')}}</span></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-random "></i>
						<h3>Purchase Return</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $purchase_return[0]->grand_total, 0, '.', '') }}</span></p>
							<p class="mt-2">Return <span class="float-right">{{$total_purchase_return}}</span></p>
							<p class="mt-2">Tax <span
									class="float-right">{{number_format((float) $purchase_return[0]->tax, 0, '.', '')}}</span>
							</p>
						</div>
					</div>
				</div>
			</div>



			<div class="row mt-2">
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-dollar"></i>
						<h3>Payment Recieved</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $payment_recieved, 0, '.', '') }}</span></p>
							<p class="mt-2">Recieved <span class="float-right">{{$payment_recieved_number}}</span></p>
							<p class="mt-2">Cash <span
									class="float-right">{{number_format((float) $cash_payment_sale, 0, '.', '')}}</span></p>
							<p class="mt-2">Cheque <span
									class="float-right">{{number_format((float) $cheque_payment_sale, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Credit Card <span
									class="float-right">{{number_format((float) $credit_card_payment_sale, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Gift Card <span
									class="float-right">{{number_format((float) $gift_card_payment_sale, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Paypal <span
									class="float-right">{{number_format((float) $paypal_payment_sale, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Deposit <span
									class="float-right">{{number_format((float) $deposit_payment_sale, 0, '.', '')}}</span>
							</p>
							<p class="mt-2 text-primary"><strong>UPI</strong> <span
									class="float-right"><strong>{{number_format((float) $upi_payment_sale, 0, '.', '')}}</strong></span>
							</p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-dollar"></i>
						<h3>Payment Sent</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $payment_sent, 0, '.', '') }}</span></p>
							<p class="mt-2">Recieved <span class="float-right">{{$payment_sent_number}}</span></p>
							<p class="mt-2">Cash <span
									class="float-right">{{number_format((float) $cash_payment_purchase, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Cheque <span
									class="float-right">{{number_format((float) $cheque_payment_purchase, 0, '.', '')}}</span>
							</p>
							<p class="mt-2">Credit Card <span
									class="float-right">{{number_format((float) $credit_card_payment_purchase, 0, '.', '')}}</span>
							</p>
							<p class="mt-2 text-primary"><strong>UPI</strong> <span
									class="float-right"><strong>{{number_format((float) $upi_payment_purchase, 0, '.', '')}}</strong></span>
							</p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-dollar"></i>
						<h3>Expense</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $expense, 0, '.', '') }}</span></p>
							<p class="mt-2">Expense <span class="float-right">{{$total_expense}}</span></p>
						</div>
					</div>
				</div>
				<div class="col-md-3">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-dollar"></i>
						<h3>Payroll</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Amount <span class="float-right">
									{{number_format((float) $payroll, 0, '.', '') }}</span></p>
							<p class="mt-2">Payroll <span class="float-right">{{$total_payroll}}</span></p>
						</div>
					</div>
				</div>
			</div>
			<div class="row mt-2">
				<div class="col-md-4 offset-md-4">
					<div class="colored-box" style="border-radius: 24px;">
						<i class="fa fa-dollar"></i>
						<h3>Cash in Hand</h3>
						<hr>
						<div class="mt-3">
							<p class="mt-2">Recieved <span class="float-right">
									{{number_format((float) ($payment_recieved), 0, '.', '') }}</span></p>
							<p class="mt-2">Sent <span class="float-right">-
									{{number_format((float) ($payment_sent), 0, '.', '') }}</span></p>
							<p class="mt-2">Sale Return <span class="float-right">-
									{{number_format((float) $return[0]->grand_total, 0, '.', '')}}</span></p>
							<p class="mt-2">Purchase Return <span class="float-right">
									{{number_format((float) $purchase_return[0]->grand_total, 0, '.', '')}}</span></p>
							<p class="mt-2">Expense <span class="float-right">-
									{{number_format((float) $expense, 0, '.', '')}}</span></p>
							<p class="mt-2">Payroll <span class="float-right">-
									{{number_format((float) $payroll, 0, '.', '')}}</span></p>
							<p class="mt-2">In Hand <span
									class="float-right">{{number_format((float) ($payment_recieved - $payment_sent - $return[0]->grand_total + $purchase_return[0]->grand_total - $expense - $payroll), 0, '.', '') }}</span>
							</p>
						</div>
					</div>
				</div>
			</div>
			<div class="row mt-2">
				@foreach($warehouse_name as $key => $name)
					<div class="col-md-4">
						<div class="colored-box">
							<i class="fa fa-money"></i>
							<h3>{{$name}}</h3>
							<h4 class="text-center mt-3">
								{{number_format((float) ($warehouse_sale[$key][0]->grand_total - $warehouse_purchase[$key][0]->grand_total - $warehouse_return[$key][0]->grand_total + $warehouse_purchase_return[$key][0]->grand_total), 0, '.', '') }}
							</h4>
							<p class="text-center">
								Sale {{number_format((float) ($warehouse_sale[$key][0]->grand_total), 0, '.', '')}} - Purchase
								{{number_format((float) ($warehouse_purchase[$key][0]->grand_total), 0, '.', '')}} - Sale Return
								{{number_format((float) ($warehouse_return[$key][0]->grand_total), 0, '.', '')}} + Purchase
								Return {{number_format((float) ($warehouse_purchase_return[$key][0]->grand_total), 0, '.', '')}}
							</p>
							<hr style="border-color: rgba(0, 0, 0, 0.2);">
							<h4 class="text-center">
								{{number_format((float) (($warehouse_sale[$key][0]->grand_total - $warehouse_sale[$key][0]->tax) - ($warehouse_purchase[$key][0]->grand_total - $warehouse_purchase[$key][0]->tax) - ($warehouse_return[$key][0]->grand_total - $warehouse_return[$key][0]->tax) + ($warehouse_purchase_return[$key][0]->grand_total - $warehouse_purchase_return[$key][0]->tax)), 0, '.', '') }}
							</h4>
							<p class="text-center">
								Net Sale
								{{number_format((float) ($warehouse_sale[$key][0]->grand_total - $warehouse_sale[$key][0]->tax), 0, '.', '')}}
								- Net Purchase
								{{number_format((float) ($warehouse_purchase[$key][0]->grand_total - $warehouse_purchase[$key][0]->tax), 0, '.', '')}}
								- Net Sale Return
								{{number_format((float) ($warehouse_return[$key][0]->grand_total - $warehouse_return[$key][0]->tax), 0, '.', '')}}
								+ Net Purchase Return
								{{number_format((float) ($warehouse_purchase_return[$key][0]->grand_total - $warehouse_purchase_return[$key][0]->tax), 0, '.', '')}}
							</p>
							<hr style="border-color: rgba(0, 0, 0, 0.2);">
							<h4 class="text-center">{{number_format((float) $warehouse_expense[$key], 0, '.', '') }}</h4>
							<p class="text-center">Expense</p>
						</div>
					</div>
				@endforeach
			</div>

		</div>
	</section>

@endsection

@push('scripts')
	<script type="text/javascript">

		$("ul#report").siblings('a').attr('aria-expanded', 'true');
		$("ul#report").addClass("show");
		$("ul#report #profit-loss-report-menu").addClass("active");

		$(".daterangepicker-field").daterangepicker({
			callback: function (startDate, endDate, period) {
				var start_date = startDate.format('YYYY-MM-DD');
				var end_date = endDate.format('YYYY-MM-DD');
				var title = start_date + ' To ' + end_date;
				$(this).val(title);
				$('input[name="start_date"]').val(start_date);
				$('input[name="end_date"]').val(end_date);
			}
		});
	</script>
@endpush