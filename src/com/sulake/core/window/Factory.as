package com.sulake.core.window
{
   import com.sulake.core.window.components.ActivatorController;
   import com.sulake.core.window.components.BackgroundController;
   import com.sulake.core.window.components.BitmapWrapperController;
   import com.sulake.core.window.components.BorderController;
   import com.sulake.core.window.components.ButtonController;
   import com.sulake.core.window.components.CanvasController;
   import com.sulake.core.window.components.CheckBoxController;
   import com.sulake.core.window.components.ContainerButtonController;
   import com.sulake.core.window.components.ContainerController;
   import com.sulake.core.window.components.DisplayObjectWrapperController;
   import com.sulake.core.window.components.DropMenuController;
   import com.sulake.core.window.components.DropMenuItemController;
   import com.sulake.core.window.components.FrameController;
   import com.sulake.core.window.components.HeaderController;
   import com.sulake.core.window.components.IconController;
   import com.sulake.core.window.components.InteractiveController;
   import com.sulake.core.window.components.ItemGridController;
   import com.sulake.core.window.components.ItemListController;
   import com.sulake.core.window.components.PasswordFieldController;
   import com.sulake.core.window.components.RadioButtonController;
   import com.sulake.core.window.components.RegionController;
   import com.sulake.core.window.components.ScalerController;
   import com.sulake.core.window.components.ScrollableItemListWindow;
   import com.sulake.core.window.components.ScrollbarController;
   import com.sulake.core.window.components.ScrollbarLiftController;
   import com.sulake.core.window.components.SelectableButtonController;
   import com.sulake.core.window.components.SelectorController;
   import com.sulake.core.window.components.TabButtonController;
   import com.sulake.core.window.components.TabContainerButtonController;
   import com.sulake.core.window.components.TabContextController;
   import com.sulake.core.window.components.TabSelectorController;
   import com.sulake.core.window.components.TextController;
   import com.sulake.core.window.components.TextFieldController;
   import com.sulake.core.window.components.ToolTipController;
   import com.sulake.core.window.enum.WindowType;
   import flash.utils.Dictionary;
   
   public class Factory
   {
       
      
      protected var var_26:Dictionary;
      
      public function Factory()
      {
         super();
         var_26 = new Dictionary();
         var_26[WindowType.const_447] = WindowController;
         var_26[WindowType.const_1232] = ActivatorController;
         var_26[WindowType.const_516] = BackgroundController;
         var_26[WindowType.const_689] = BorderController;
         var_26[WindowType.const_446] = ButtonController;
         var_26[WindowType.const_495] = ButtonController;
         var_26[WindowType.const_587] = SelectableButtonController;
         var_26[WindowType.const_608] = SelectableButtonController;
         var_26[WindowType.const_681] = SelectableButtonController;
         var_26[WindowType.const_690] = BitmapWrapperController;
         var_26[WindowType.const_666] = CanvasController;
         var_26[WindowType.const_531] = CheckBoxController;
         var_26[WindowType.const_272] = ContainerController;
         var_26[WindowType.const_661] = ContainerButtonController;
         var_26[WindowType.const_941] = InteractiveController;
         var_26[WindowType.const_535] = DisplayObjectWrapperController;
         var_26[WindowType.const_1265] = ScrollbarLiftController;
         var_26[WindowType.const_366] = DropMenuController;
         var_26[WindowType.const_454] = DropMenuItemController;
         var_26[WindowType.const_314] = FrameController;
         var_26[WindowType.const_677] = HeaderController;
         var_26[WindowType.const_900] = IconController;
         var_26[WindowType.const_780] = ItemListController;
         var_26[WindowType.const_292] = ItemListController;
         var_26[WindowType.const_285] = ItemListController;
         var_26[WindowType.const_763] = ItemGridController;
         var_26[WindowType.const_435] = ItemGridController;
         var_26[WindowType.const_591] = ItemGridController;
         var_26[WindowType.const_636] = PasswordFieldController;
         var_26[WindowType.const_507] = RadioButtonController;
         var_26[WindowType.const_380] = RegionController;
         var_26[WindowType.const_925] = ScalerController;
         var_26[WindowType.const_433] = ScrollbarController;
         var_26[WindowType.const_585] = ScrollbarController;
         var_26[WindowType.const_806] = ButtonController;
         var_26[WindowType.const_801] = ButtonController;
         var_26[WindowType.const_948] = ButtonController;
         var_26[WindowType.const_795] = ButtonController;
         var_26[WindowType.const_759] = ScrollbarLiftController;
         var_26[WindowType.const_854] = ScrollbarLiftController;
         var_26[WindowType.const_863] = WindowController;
         var_26[WindowType.const_733] = WindowController;
         var_26[WindowType.const_349] = ScrollableItemListWindow;
         var_26[WindowType.const_632] = SelectorController;
         var_26[WindowType.const_490] = SelectorController;
         var_26[WindowType.WINDOW_TYPE_TAB_SELECTOR] = TabSelectorController;
         var_26[WindowType.const_673] = TabButtonController;
         var_26[WindowType.const_802] = TabContainerButtonController;
         var_26[WindowType.const_846] = ContainerController;
         var_26[WindowType.const_336] = TabContextController;
         var_26[WindowType.const_577] = TextController;
         var_26[WindowType.const_645] = TextFieldController;
         var_26[WindowType.const_301] = ToolTipController;
      }
      
      public function getWindowClassByType(param1:uint) : Class
      {
         return var_26[param1];
      }
   }
}
