@extends('layout.main') @section('content')

@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif
<section class="forms">
    <div class="container-fluid">
        <div class="row">
            <div class="col-md-12">
                <div class="card" style="border-radius: 24px; box-shadow: 0 10px 40px rgba(0,0,0,0.04); overflow: hidden; border: none;">
                    <div class="card-header d-flex align-items-center mb-2 pb-0" style="border-bottom: none; background: transparent; padding: 20px 20px 0;">
                        <h4 style="font-weight: 700; font-size: 1.25rem;"><i class="dripicons-plus text-indigo mr-2"></i>Add User</h4>
                    </div>
                    <div class="card-body" style="padding: 20px;">
                        <p class="text-muted mb-4"><small><i class="fa fa-info-circle mr-1"></i> The field labels marked with * are required input fields.</small></p>
                        {!! Form::open(['route' => 'user.store', 'method' => 'post', 'files' => true]) !!}
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>UserName *</strong> </label>
                                        <input type="text" name="name" required class="form-control" style="border-radius: 12px;">
                                        @if($errors->has('name'))
                                       <span>
                                           <strong>{{ $errors->first('name') }}</strong>
                                        </span>
                                        @endif
                                    </div>
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Password *</strong> </label>
                                        <div class="input-group">
                                            <input type="password" name="password" required class="form-control" style="border-radius: 12px 0 0 12px;">
                                            <div class="input-group-append">
                                                <button id="genbutton" type="button" class="btn btn-default" style="border-radius: 0 12px 12px 0;">Generate</button>
                                            </div>
                                            @if($errors->has('password'))
                                            <span>
                                               <strong>{{ $errors->first('password') }}</strong>
                                            </span>
                                            @endif
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Email *</strong></label>
                                        <input type="email" name="email" placeholder="example@example.com" required class="form-control" style="border-radius: 12px;">
                                        @if($errors->has('email'))
                                       <span>
                                           <strong>{{ $errors->first('email') }}</strong>
                                        </span>
                                        @endif
                                    </div>
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Phone Number *</strong></label>
                                        <input type="text" name="phone_number" required class="form-control" style="border-radius: 12px;">
                                        @if($errors->has('phone_number'))
                                            <span>
                                               <strong>{{ $errors->first('phone_number') }}</strong>
                                            </span>
                                        @endif
                                    </div>
                                    <div class="customer-section">
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Address *</strong></label>
                                            <input type="text" name="address" class="form-control customer-input" style="border-radius: 12px;">
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>State</strong></label>
                                            <input type="text" name="state" class="form-control" style="border-radius: 12px;">
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Country</strong></label>
                                            <input type="text" name="country" class="form-control" style="border-radius: 12px;">
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <input class="mt-2" type="checkbox" name="is_active" value="1" checked>
                                        <label class="mt-2" style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Active</strong></label>
                                    </div>
                                    <div class="form-group">
                                        <input type="submit" value="submit" class="btn btn-info w-100 mt-4" style="border-radius: 12px; font-weight: 700; text-transform: uppercase;">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Company Name</strong></label>
                                        <input type="text" name="company_name" class="form-control" style="border-radius: 12px;">
                                    </div>
                                    <div class="form-group">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Role *</strong></label>
                                        <select name="role_id" required class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select Role..." data-style="btn-light">
                                          @foreach($lims_role_list as $role)
                                              <option value="{{$role->id}}">{{$role->name}}</option>
                                          @endforeach
                                        </select>
                                    </div>
                                    <div class="customer-section">
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Customer Group *</strong></label>
                                            <select name="customer_group_id" class="selectpicker form-control customer-input" data-live-search="true" data-live-search-style="contains" title="Select customer_group..." data-style="btn-light">
                                              @foreach($lims_customer_group_list as $customer_group)
                                                  <option value="{{$customer_group->id}}">{{$customer_group->name}}</option>
                                              @endforeach
                                            </select>
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>name *</strong></label>
                                            <input type="text" name="customer_name" class="form-control customer-input" style="border-radius: 12px;">
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Tax Number</strong></label>
                                            <input type="text" name="tax_number" class="form-control" style="border-radius: 12px;">
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>City *</strong></label>
                                            <input type="text" name="city" class="form-control customer-input" style="border-radius: 12px;">
                                        </div>
                                        <div class="form-group">
                                            <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Postal Code</strong></label>
                                            <input type="text" name="postal_code" class="form-control" style="border-radius: 12px;">
                                        </div>
                                    </div>
                                    <div class="form-group" id="biller-id">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Biller *</strong></label>
                                        <select name="biller_id" required class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select Biller..." data-style="btn-light">
                                          @foreach($lims_biller_list as $biller)
                                              <option value="{{$biller->id}}">{{$biller->name}}</option>
                                          @endforeach
                                        </select>
                                    </div>
                                    <div class="form-group" id="warehouseId">
                                        <label style="text-transform: uppercase; font-size: 0.75rem; font-weight: 700;"><strong>Warehouse *</strong></label>
                                        <select name="warehouse_id" required class="selectpicker form-control" data-live-search="true" data-live-search-style="contains" title="Select Warehouse..." data-style="btn-light">
                                          @foreach($lims_warehouse_list as $warehouse)
                                              <option value="{{$warehouse->id}}">{{$warehouse->name}}</option>
                                          @endforeach
                                        </select>
                                    </div>
                                </div>
                            </div>
                        {!! Form::close() !!}
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>


@endsection

@push('scripts')
<script type="text/javascript">

    $("ul#people").siblings('a').attr('aria-expanded','true');
    $("ul#people").addClass("show");
    $("ul#people #user-create-menu").addClass("active");

    $('#warehouseId').hide();
    $('#biller-id').hide();
    $('.customer-section').hide();

    $('.selectpicker').selectpicker({
      style: 'btn-link',
    });

    $('#genbutton').on("click", function(){
      $.get('genpass', function(data){
        $("input[name='password']").val(data);
      });
    });

    $('select[name="role_id"]').on('change', function() {
        if($(this).val() == 5) {
            $('#biller-id').hide(300);
            $('#warehouseId').hide(300);
            $('.customer-section').show(300);
            $('.customer-input').prop('required',true);
            $('select[name="warehouse_id"]').prop('required',false);
            $('select[name="biller_id"]').prop('required',false);
        }
        else if($(this).val() > 2 && $(this).val() != 5) {
            $('select[name="warehouse_id"]').prop('required',true);
            $('select[name="biller_id"]').prop('required',true);
            $('#biller-id').show(300);
            $('#warehouseId').show(300);
            $('.customer-section').hide(300);
            $('.customer-input').prop('required',false);
        }
        else {
            $('select[name="warehouse_id"]').prop('required',false);
            $('select[name="biller_id"]').prop('required',false);
            $('#biller-id').hide(300);
            $('#warehouseId').hide(300);
            $('.customer-section').hide(300);
            $('.customer-input').prop('required',false);
        }
    });
</script>
@endpush
