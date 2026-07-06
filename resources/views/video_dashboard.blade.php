@extends('layout.main')
@section('content')

@if(session()->has('not_permitted'))
  <div class="alert alert-danger alert-dismissible text-center"><button type="button" class="close" data-dismiss="alert" aria-label="Close"><span aria-hidden="true">&times;</span></button>{{ session()->get('not_permitted') }}</div>
@endif

<section class="video-dashboard" style="position: relative; width: 100%; height: calc(100vh - 70px); background-color: #000; overflow: hidden; padding: 0; margin: 0;">
    @if($general_setting->site_video)
        <video autoplay loop playsinline style="width: 100%; height: 100%; object-fit: cover; display: block; position: absolute; top: 0; left: 0;">
            <source src="{{url('public/video', $general_setting->site_video)}}" type="video/mp4">
            Your browser does not support the video tag.
        </video>
    @else
        <div class="container-fluid" style="height: 100%; display: flex; justify-content: center; align-items: center;">
            <div class="no-video text-center" style="padding: 50px; background: #fff; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); z-index: 10;">
                <i class="dripicons-camrecorder" style="font-size: 60px; color: #7c5cc4; margin-bottom: 20px; display: block;"></i>
                <h3 style="color: #333;">Welcome to {{$general_setting->site_title}}</h3>
                <p style="color: #777;">Please upload a dashboard video in General Settings to display it here.</p>
                <a href="{{route('setting.general')}}" class="btn btn-primary mt-3">Go to Settings</a>
            </div>
        </div>
    @endif
</section>

@endsection

@push('scripts')
<script type="text/javascript">
    // Custom sidebar tracking if needed
    // $("ul#dashboard-menu").addClass("active");
</script>
@endpush
