package
{
   import com.sulake.habbo.communication.demo.HabboCommunicationDemo;
   import mx.core.SimpleApplication;
   import images.CloudRight;
   import images.CloudLeft;

   public class HabboCommunicationDemoCom extends SimpleApplication
   {

      public static var HabboCommunicationDemo:Class = HabboCommunicationDemo;

      public static var login_window:Class = HabboCommunicationDemoCom_login_window;

      public static var hotel_view_window:Class = HabboCommunicationDemoCom_hotel_view_window;

      public static var manifest:Class = HabboCommunicationDemoCom_manifest;

      public static var cloud_left:Class = CloudLeft;

      public static var cloud_right:Class = CloudRight;

      public function HabboCommunicationDemoCom()
      {
         super();
      }
   }
}
