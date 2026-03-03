<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
              <div class="space-y-5 sm:space-y-6">
                <div
                  class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
                >
                  <div class="px-6 py-5">
                    <h3
                      class="text-base font-medium text-gray-800 dark:text-white/90"
                    >
                      Default Tooltip
                    </h3>
                  </div>
                  <div
                    class="border-t border-gray-100 p-6 dark:border-gray-800"
                  >
                    <!-- Reusable Tooltip Component
Usage:
<button data-tooltip="Your tooltip text" data-tooltip-placement="top" data-tooltip-variant="default">
  Hover me
</button>

Attributes:
- data-tooltip: The tooltip content (required)
- data-tooltip-placement: top, right, bottom, left (optional, default: top)
- data-tooltip-variant: default, dark (optional, default: default)
-->

<!-- Example Usage -->
<div class="flex flex-wrap gap-4">
  <!-- Default Tooltip - Top -->
  <button
    data-tooltip="This is a tooltip"
    data-tooltip-placement="top"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Default Tooltip
  </button>
</div>

<!-- Tooltip functionality is now automatically initialized via index.js -->
<!-- To reinitialize tooltips after adding new elements dynamically, call: window.initTooltips() -->
</div>
                </div>

                <div
                  class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
                >
                  <div class="px-6 py-5">
                    <h3
                      class="text-base font-medium text-gray-800 dark:text-white/90"
                    >
                      White and Dark Tooltip
                    </h3>
                  </div>
                  <div
                    class="border-t border-gray-100 p-6 dark:border-gray-800"
                  >
                    <div class="flex items-center gap-10">
  <!-- White -->
  <button
    data-tooltip="This is a tooltip"
    data-tooltip-placement="top"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    White Tooltip
  </button>
  <!-- Dark -->
  <button
    data-tooltip="This is a tooltip"
    data-tooltip-placement="top"
    data-tooltip-variant="dark"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Dark Tooltip Top
  </button>
</div>
</div>
                </div>

                <div
                  class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
                >
                  <div class="px-6 py-5">
                    <h3
                      class="text-base font-medium text-gray-800 dark:text-white/90"
                    >
                      Tooltip Placement
                    </h3>
                  </div>
                  <div
                    class="border-t border-gray-100 p-6 dark:border-gray-800"
                  >
                    <div class="flex flex-col items-center gap-10 sm:flex-row">
  <!-- Default Tooltip - Top -->
  <button
    data-tooltip="This is a tooltip"
    data-tooltip-placement="top"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Tooltip Top
  </button>

  <!-- Dark Variant - Right -->
  <button
    data-tooltip="Dark variant tooltip"
    data-tooltip-placement="right"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Tooltip Right
  </button>

  <!-- Bottom Placement -->
  <button
    data-tooltip="Tooltip on bottom"
    data-tooltip-placement="bottom"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Tooltip Bottom
  </button>

  <!-- Left Placement -->
  <button
    data-tooltip="Tooltip on left side"
    data-tooltip-placement="left"
    class="bg-brand-500 shadow-theme-xs inline-flex rounded-lg px-4 py-3 text-sm font-medium text-white"
  >
    Tooltip Left
  </button>
</div>
</div>
                </div>
              </div>