package FloatDemo
  function circleArea
    input Real radius;
    output Real area;
  algorithm
    area := 3.141592653589793 * radius * radius;
  end circleArea;

  model CheckIEEE754
    constant Real area = circleArea(2.5); // 19.634954084936208
    constant Real posInf = Modelica.Constants.inf;
    Real indeterminate = 0.0 / 0.0;
    Boolean nanNotEqual = (indeterminate <> indeterminate);
  end CheckIEEE754;
end FloatDemo;
