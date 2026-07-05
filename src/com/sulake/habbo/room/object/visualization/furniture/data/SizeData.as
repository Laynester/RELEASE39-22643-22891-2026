package com.sulake.habbo.room.object.visualization.furniture.data
{
   import com.sulake.core.utils.Map;
   import com.sulake.room.utils.XMLValidator;

   public class SizeData
   {

      public static const const_1126:int = 0;

      public static const const_298:int = 1000;

      private var var_211:Map;

      private var var_1056:int = -1;

      private var _colors:Map;

      private var var_1057:int = 360;

      private var var_1635:int = 0;

      private var var_587:DirectionData = null;

      private var _defaultDirection:DirectionData = null;

      public function SizeData(param1:int, param2:int)
      {
         super();
         if (param1 < 0)
         {
            param1 = 0;
         }
         if (param1 > const_298)
         {
            param1 = const_298;
         }
         var_1635 = param1;
         if (param2 < 1)
         {
            param2 = 1;
         }
         if (param2 > 360)
         {
            param2 = 360;
         }
         var_1057 = param2;
         _defaultDirection = new DirectionData(param1);
         var_211 = new Map();
         _colors = new Map();
      }

      public function getDirectionValue(param1:int):int
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = (param1 % 360 + 360 + var_1057 / 2) % 360 / var_1057;
         if (var_211.getValue(String(_loc2_)) != null)
         {
            return _loc2_;
         }
         _loc2_ = (param1 % 360 + 360) % 360;
         var _loc3_:int = -1;
         var _loc4_:int = -1;
         var _loc5_:int = 0;
         while (_loc5_ < var_211.length)
         {
            _loc6_ = int(var_211.getKey(_loc5_)) * var_1057;
            _loc7_ = (_loc6_ - _loc2_ + 360) % 360;
            if (_loc7_ > 180)
            {
               _loc7_ = 360 - _loc7_;
            }
            if (_loc7_ < _loc3_ || _loc3_ < 0)
            {
               _loc3_ = _loc7_;
               _loc4_ = _loc5_;
            }
            _loc5_++;
         }
         if (_loc4_ >= 0)
         {
            return int(var_211.getKey(_loc4_));
         }
         return const_1126;
      }

      private function method_5(k:DirectionData, _arg_2:XMLList):Boolean
      {
         var _local_5:XML;
         var _local_6:int;
         var _local_7:String;
         var _local_8:String;
         var _local_9:int;
         var _local_10:int;
         if (((k == null) || (_arg_2 == null)))
         {
            return false;
         }
         var _local_3:Array = ["id"];
         var _local_4:int;
         while (_local_4 < _arg_2.length())
         {
            _local_5 = _arg_2[_local_4];
            if (!XMLValidator.checkRequiredAttributes(_local_5, _local_3))
            {
               return false;
            }
            _local_6 = int(_local_5.@id);
            if (((_local_6 < 0) || (_local_6 >= this.layerCount)))
            {
               return false;
            }
            _local_7 = _local_5.@tag;
            if (_local_7.length > 0)
            {
               k.setTag(_local_6, _local_7);
            }
            _local_8 = _local_5.@ink;
            switch (_local_8)
            {
               case "ADD":
                  k.setInk(_local_6, LayerData.const_748);
                  break;
               case "SUBTRACT":
                  k.setInk(_local_6, LayerData.const_829);
                  break;
               case "DARKEN":
                  k.setInk(_local_6, LayerData.INK_DARKEN);
                  break;
            }

            _local_7 = _local_5.@alpha;
            if (_local_7.length > 0)
            {
               k.setAlpha(_local_6, int(_local_7));
            }
            _local_7 = _local_5.@ignoreMouse;
            if (_local_7.length > 0)
            {
               _local_9 = int(_local_7);
               k.setIgnoreMouse(_local_6, (!(_local_9 == 0)));
            }
            _local_7 = _local_5.@x;
            if (_local_7.length > 0)
            {
               k.setXOffset(_local_6, int(_local_7));
            }
            _local_7 = _local_5.@y;
            if (_local_7.length > 0)
            {
               k.setYOffset(_local_6, int(_local_7));
            }
            _local_7 = _local_5.@z;
            if (_local_7.length > 0)
            {
               _local_10 = int(_local_7);
               k.setZOffset(_local_6, (Number(_local_10) / -1000));
            }
            _local_4++;
         }
         return true;
      }

      public function getZOffset(param1:int, param2:int):Number
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getZOffset(param1);
         }
         return LayerData.const_432;
      }

      public function defineColors(param1:XML):Boolean
      {
         var _loc8_:* = null;
         var _loc9_:* = null;
         var _loc10_:* = null;
         var _loc11_:int = 0;
         var _loc12_:* = null;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         if (param1 == null)
         {
            return true;
         }
         var _loc2_:* = null;
         var _loc4_:* = ["id"];
         var _loc5_:* = ["id", "color"];
         var _loc6_:XMLList = param1.color;
         var _loc7_:int = 0;
         while (_loc7_ < _loc6_.length())
         {
            _loc8_ = _loc6_[_loc7_];
            if (!XMLValidator.checkRequiredAttributes(_loc8_, _loc4_))
            {
               return false;
            }
            _loc9_ = _loc8_.@id;
            if (_colors.getValue(_loc9_) != null)
            {
               return false;
            }
            _loc2_ = new ColorData(layerCount);
            _loc10_ = _loc8_.colorLayer;
            _loc11_ = 0;
            while (_loc11_ < _loc10_.length())
            {
               _loc12_ = _loc10_[_loc11_];
               if (!XMLValidator.checkRequiredAttributes(_loc12_, _loc5_))
               {
                  _loc2_.dispose();
                  return false;
               }
               _loc13_ = int(_loc12_.@id);
               _loc14_ = parseInt(_loc12_.@color, 16);
               _loc2_.setColor(_loc14_, _loc13_);
               _loc11_++;
            }
            if (_loc2_ != null)
            {
               _colors.add(_loc9_, _loc2_);
            }
            _loc7_++;
         }
         return true;
      }

      private function getDirectionData(param1:int):DirectionData
      {
         if (param1 == var_1056)
         {
            return var_587;
         }
         var _loc2_:* = null;
         _loc2_ = var_211.getValue(String(param1)) as DirectionData;
         if (_loc2_ == null)
         {
            _loc2_ = _defaultDirection;
         }
         var_1056 = param1;
         var_587 = _loc2_;
         return var_587;
      }

      public function getAlpha(param1:int, param2:int):int
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getAlpha(param1);
         }
         return LayerData.const_356;
      }

      public function dispose():void
      {
         var _loc2_:* = null;
         var _loc3_:* = null;
         if (_defaultDirection != null)
         {
            _defaultDirection.dispose();
            _defaultDirection = null;
         }
         var _loc1_:int = 0;
         if (var_211 != null)
         {
            _loc2_ = null;
            _loc1_ = 0;
            while (_loc1_ < var_211.length)
            {
               _loc2_ = var_211.getWithIndex(_loc1_) as DirectionData;
               if (_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            var_211.dispose();
            var_211 = null;
         }
         var_587 = null;
         if (_colors != null)
         {
            _loc3_ = null;
            _loc1_ = 0;
            while (_loc1_ < _colors.length)
            {
               _loc3_ = _colors.getWithIndex(_loc1_) as ColorData;
               if (_loc3_ != null)
               {
                  _loc3_.dispose();
               }
               _loc1_++;
            }
            _colors.dispose();
            _colors = null;
         }
      }

      public function defineLayers(param1:XML):Boolean
      {
         if (param1 == null)
         {
            return false;
         }
         var _loc3_:XMLList = param1.layer;
         return method_5(_defaultDirection, _loc3_);
      }

      public function getTag(param1:int, param2:int):String
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getTag(param1);
         }
         return LayerData.const_546;
      }

      public function getColor(param1:int, param2:int):uint
      {
         var _loc3_:ColorData = _colors.getValue(String(param2)) as ColorData;
         if (_loc3_ != null)
         {
            return _loc3_.getColor(param1);
         }
         return ColorData.const_61;
      }

      public function defineDirections(param1:XML):Boolean
      {
         var _loc6_:* = null;
         var _loc7_:int = 0;
         var _loc8_:* = null;
         if (param1 == null)
         {
            return false;
         }
         var _loc2_:* = ["id"];
         var _loc3_:* = null;
         var _loc4_:XMLList = param1.direction;
         var _loc5_:int = 0;
         while (_loc5_ < _loc4_.length())
         {
            _loc6_ = _loc4_[_loc5_];
            if (!XMLValidator.checkRequiredAttributes(_loc6_, _loc2_))
            {
               return false;
            }
            _loc7_ = int(_loc6_.@id);
            _loc8_ = _loc6_.layer;
            if (var_211.getValue(String(_loc7_)) != null)
            {
               return false;
            }
            _loc3_ = new DirectionData(layerCount);
            _loc3_.copyValues(_defaultDirection);
            method_5(_loc3_, _loc8_);
            var_211.add(String(_loc7_), _loc3_);
            var_1056 = -1;
            var_587 = null;
            _loc5_++;
         }
         return true;
      }

      public function getInk(param1:int, param2:int):int
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getInk(param1);
         }
         return LayerData.const_517;
      }

      public function getXOffset(param1:int, param2:int):int
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getXOffset(param1);
         }
         return LayerData.const_401;
      }

      public function getYOffset(param1:int, param2:int):int
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getYOffset(param1);
         }
         return LayerData.const_348;
      }

      public function getIgnoreMouse(param1:int, param2:int):Boolean
      {
         var _loc3_:* = null;
         _loc3_ = getDirectionData(param2);
         if (_loc3_ != null)
         {
            return _loc3_.getIgnoreMouse(param1);
         }
         return LayerData.const_483;
      }

      public function get layerCount():int
      {
         return var_1635;
      }
   }
}
