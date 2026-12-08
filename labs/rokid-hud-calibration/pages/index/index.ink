<script setup>
export default {};
</script>

<page>
  <view class="panel">
    <text class="heading">HUD ALIGN / V0.1</text>
    <view class="mark" style="left: 65px; top: 45px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">A1</text>
    </view>
    <view class="mark" style="left: 225px; top: 45px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">A2</text>
    </view>
    <view class="mark" style="left: 385px; top: 45px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">A3</text>
    </view>
    <view class="mark" style="left: 65px; top: 145px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">B1</text>
    </view>
    <view class="mark" style="left: 225px; top: 145px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">B2</text>
    </view>
    <view class="mark" style="left: 385px; top: 145px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">B3</text>
    </view>
    <view class="mark" style="left: 65px; top: 245px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">C1</text>
    </view>
    <view class="mark" style="left: 225px; top: 245px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">C2</text>
    </view>
    <view class="mark" style="left: 385px; top: 245px;">
      <view class="arm arm-left" />
      <view class="arm arm-right" />
      <view class="arm arm-top" />
      <view class="arm arm-bottom" />
      <view class="center-dot" />
      <text class="mark-label">C3</text>
    </view>
    <text class="footer">ALIGN TARGET / HI ROKID SCREENSHOT</text>
  </view>
</page>

<style>
.panel {
  position: relative;
  width: 480px;
  height: 320px;
  background-color: transparent;
}
.heading, .footer {
  position: absolute;
  left: 0px;
  width: 480px;
  color: #40ff5e;
  text-align: center;
  font-size: 14px;
}
.heading { top: 8px; }
.footer { top: 296px; }
.mark {
  position: absolute;
  width: 30px;
  height: 30px;
}
.arm, .center-dot {
  position: absolute;
  background-color: #40ff5e;
}
.arm-left { left: 0px; top: 14px; width: 10px; height: 2px; }
.arm-right { left: 20px; top: 14px; width: 10px; height: 2px; }
.arm-top { left: 14px; top: 0px; width: 2px; height: 10px; }
.arm-bottom { left: 14px; top: 20px; width: 2px; height: 10px; }
.center-dot { left: 14px; top: 14px; width: 2px; height: 2px; }
.mark-label {
  position: absolute;
  left: 32px;
  top: 6px;
  font-size: 13px;
  color: #40ff5e;
}
</style>
