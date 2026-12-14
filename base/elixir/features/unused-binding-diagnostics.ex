defmodule UnusedBindingDiagnostics do
  # Leaving `extra = width + height` without `_` emits a compiler warning.
  def compute_area_with_warning(width, height) do
    extra = width + height
    width * height
  end

  def compute_area(width, height) do
    _extra = width + height
    width * height
  end
end
