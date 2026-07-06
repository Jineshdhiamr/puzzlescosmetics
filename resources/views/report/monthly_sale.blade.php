@extends('layout.main') @section('content')
<section>
	<div class="container-fluid">
		<div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none; padding: 20px;">
			<div class="card-body">
				{{ Form::open(['route' => ['report.monthlySaleByWarehouse', $year], 'method' => 'post', 'id' => 'report-form']) }}
				<input type="hidden" name="warehouse_id_hidden" value="{{$warehouse_id}}">
				<h4 class="text-center" style="font-weight: 700;">Monthly Sale Report &nbsp;&nbsp;
				<select class="selectpicker" id="warehouse_id" name="warehouse_id" data-style="btn-light">
					<option value="0">All Warehouse</option>
					@foreach($lims_warehouse_list as $warehouse)
					<option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
					@endforeach
				</select>
				</h4>
				{{ Form::close() }}
				<div class="table-responsive mt-4">
					<table class="table table-bordered table-modern" style="border-top: 1px solid #dee2e6; border-bottom: 1px solid #dee2e6;">
						<thead>
							<tr>
								<th><a href="{{url('report/monthly_sale/'.($year-1))}}" class="btn btn-sm btn-outline-primary" style="border-radius: 8px;"><i class="fa fa-arrow-left"></i> Previous</a></th>
						    	<th colspan="10" class="text-center" style="font-size: 1rem; font-weight: 700; color: #7c5cc4;">{{$year}}</th>
						    	<th class="text-right"><a href="{{url('report/monthly_sale/'.($year+1))}}" class="btn btn-sm btn-outline-primary" style="border-radius: 8px;">Next <i class="fa fa-arrow-right"></i></a></th>
						    </tr>
						</thead>
					    <tbody>
						    <tr>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>January</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>February</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>March</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>April</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>May</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>June</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>July</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>August</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>September</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>October</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>November</strong></td>
						      <td style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>December</strong></td>
						    </tr>
						    <tr>
						    	@foreach($total_discount as $key => $discount)
						        <td>
						        	@if($discount > 0)
							      	<strong>Product Discount</strong><br>
							      	<span>{{$discount}}</span><br><br>
							      	@endif
							      	@if($order_discount[$key] > 0)
							      	<strong>Order Discount</strong><br>
							      	<span>{{$order_discount[$key]}}</span><br><br>
							      	@endif
							      	@if($total_tax[$key] > 0)
							      	<strong>Product Tax</strong><br>
							      	<span>{{$total_tax[$key]}}</span><br><br>
							      	@endif
							      	@if($order_tax[$key] > 0)
							      	<strong>Order Tax</strong><br>
							      	<span>{{$order_tax[$key]}}</span><br><br>
							      	@endif
							      	@if($shipping_cost[$key] > 0)
							      	<strong>Shipping Cost</strong><br>
							      	<span>{{$shipping_cost[$key]}}</span><br><br>
							      	@endif
							      	@if($total[$key] > 0)
							      	<strong>grand total</strong><br>
							      	<span>{{$total[$key]}}</span><br>
							      	@endif
						        </td>
						        @endforeach
						    </tr>
					    </tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</section>


@endsection

@push('scripts')
<script type="text/javascript">

	$("ul#report").siblings('a').attr('aria-expanded','true');
    $("ul#report").addClass("show");
    $("ul#report #monthly-sale-report-menu").addClass("active");

	$('#warehouse_id').val($('input[name="warehouse_id_hidden"]').val());
	$('.selectpicker').selectpicker('refresh');

	$('#warehouse_id').on("change", function(){
		$('#report-form').submit();
	});
</script>
@endpush
