@extends('layout.main')
@section('content')

	@php
		$role = DB::table('roles')->find(Auth::user()->role_id);
		$profit_active = DB::table('permissions')
			->join('role_has_permissions', 'permissions.id', '=', 'role_has_permissions.permission_id')
			->where([
				['permissions.name', 'profit-index'],
				['role_id', $role->id]
			])->first();
		if ($role->id == 1)
			$profit_active = true;
	@endphp
	<section>
		<div class="container-fluid">
			<div class="card">
				<div class="card-body">
					<div class="col-md-12">
						<div class="col-md-6 offset-md-3 mt-3 text-center">
							{{ Form::open(['route' => 'report.warehouseStock', 'method' => 'post', 'id' => 'report-form']) }}
							<input type="hidden" name="warehouse_id_hidden" value="{{$warehouse_id}}">
							<h3>Stock Chart </h3>
							<p>Select warehouse to view chart</p>
							<select class="form-control mb-3" id="warehouse_id" name="warehouse_id">
								<option value="0">All Warehouse</option>
								@foreach($lims_warehouse_list as $warehouse)
									<option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
								@endforeach
							</select>
							{{ Form::close() }}
						</div>

						<div class="col-md-6 offset-md-3 mt-3 mb-3">
							<div class="row">
								<div class="col-md-6">
									<span>Total Items</span>
									<h2><strong>{{number_format((float) $total_item, 0, '.', '') }}</strong></h2>
								</div>
								<div class="col-md-6">
									<span>Total Quantity</span>
									<h2><strong>{{number_format((float) $total_qty, 0, '.', '') }}</strong></h2>
								</div>
							</div>
						</div>

						<div class="col-md-5 offset-md-3 mt-2">
							<div class="pie-chart">
								@php
									if ($general_setting->theme == 'default.css') {
										$color = '#733686';
										$color_rgba = 'rgba(115, 54, 134, 0.8)';
									} elseif ($general_setting->theme == 'green.css') {
										$color = '#2ecc71';
										$color_rgba = 'rgba(46, 204, 113, 0.8)';
									} elseif ($general_setting->theme == 'blue.css') {
										$color = '#3498db';
										$color_rgba = 'rgba(52, 152, 219, 0.8)';
									} elseif ($general_setting->theme == 'dark.css') {
										$color = '#34495e';
										$color_rgba = 'rgba(52, 73, 94, 0.8)';
									}
								 @endphp
								<canvas id="pieChart" data-color="{{$color}}" data-color_rgba="{{$color_rgba}}"
									data-price={{$total_price}} data-cost={{$total_cost}} width="10" height="10"
									data-label1="Stock Value by Price" data-label2="Stock Value by Cost" @if($profit_active)
									data-label3="Estimate Profit" @endif> </canvas>
							</div>
						</div>
					</div>
				</div>
			</div>
		</div>
	</section>


@endsection

@push('scripts')
	<script type="text/javascript">
		$("ul#report").siblings('a').attr('aria-expanded', 'true');
		$("ul#report").addClass("show");
		$("ul#report #warehouse-stock-report-menu").addClass("active");

		$('#warehouse_id').val($('input[name="warehouse_id_hidden"]').val());
		$('.selectpicker').selectpicker('refresh');

		$('#warehouse_id').on("change", function () {
			$('#report-form').submit();
		});
	</script>
@endpush