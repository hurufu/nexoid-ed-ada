package Nexoid.Types is

    generic type Element_Type is private;

    package Optional is
        type Optional (Has_Element : Boolean) is record
            case Has_Element is
                when False => Null;
                when True  => Element : Element_Type;
            end case;
        end record;
    end Optional;

end;
