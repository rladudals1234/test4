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
                    Responsive image
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-4 sm:p-6 dark:border-gray-800"
                >
                  <div class="relative">
  <div id="pane" class="overflow-hidden">
    <img
      src="../../../images/grid-image/image-01.png"
      alt="Cover"
      class="w-full border border-gray-200 rounded-xl dark:border-gray-800"
    />
  </div>
  <div
    id="ghostpane"
    class="absolute top-0 left-0 duration-300 ease-in-out"
  ></div>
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
                    Image in 2 Grid
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-4 sm:p-6 dark:border-gray-800"
                >
                  <div class="grid grid-cols-1 gap-5 sm:grid-cols-2">
  <div>
    <img
      src="../../../images/grid-image/image-02.png"
      alt="image grid"
      class="rounded-xl border border-gray-200 dark:border-gray-800"
    />
  </div>

  <div>
    <img
      src="../../../images/grid-image/image-03.png"
      alt="image grid"
      class="rounded-xl border border-gray-200 dark:border-gray-800"
    />
  </div>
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
                    Image in 3 Grid
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-4 sm:p-6 dark:border-gray-800"
                >
                  <div class="grid grid-cols-1 gap-5 sm:grid-cols-2 xl:grid-cols-3">
  <div>
    <img
      src="../../../images/grid-image/image-04.png"
      alt="image grid"
      class="rounded-xl border border-gray-200 dark:border-gray-800"
    />
  </div>

  <div>
    <img
      src="../../../images/grid-image/image-05.png"
      alt="image grid"
      class="rounded-xl border border-gray-200 dark:border-gray-800"
    />
  </div>

  <div>
    <img
      src="../../../images/grid-image/image-06.png"
      alt="image grid"
      class="rounded-xl border border-gray-200 dark:border-gray-800"
    />
  </div>
</div>
</div>
              </div>
            </div>
