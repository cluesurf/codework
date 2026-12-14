namespace DocDemo;

type
  MathHelper = public class
  public
    /// <summary>Doubles the supplied integer.</summary>
    /// <param name="n">The input value to double.</param>
    /// <returns>The value of n multiplied by 2.</returns>
    class method Double(n: Integer): Integer;
    begin
      exit n * 2;
    end;
  end;

end.
