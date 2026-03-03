<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
            <div class="space-y-5 sm:space-y-6">
              <div
                class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
              >
                <div class="px-5 py-4 sm:px-6 sm:py-5">
                  <h3
                    class="text-base font-medium text-gray-800 dark:text-white/90"
                  >
                    Basic Table 1
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-5 sm:p-6 dark:border-gray-800"
                >
                  <!-- ====== Table Six Start -->
                  <div
  class="overflow-hidden rounded-xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
>
  <div class="max-w-full overflow-x-auto custom-scrollbar">
    <table class="w-full min-w-[1102px]">
      <thead>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <th class="px-5 py-3 text-left sm:px-6">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              User
            </p>
          </th>
          <th class="px-5 py-3 text-left sm:px-6">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Project Name
            </p>
          </th>
          <th class="px-5 py-3 text-left sm:px-6">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Team
            </p>
          </th>
          <th class="px-5 py-3 text-left sm:px-6">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Status
            </p>
          </th>
          <th class="px-5 py-3 text-left sm:px-6">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Budget
            </p>
          </th>
        </tr>
      </thead>
      <tbody>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <td class="px-5 py-4 sm:px-6" colspan="1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-17.jpg" alt="brand" />
              </div>
              <div>
                <span
                  class="block font-medium text-gray-800 text-theme-sm dark:text-white/90"
                >
                  Lindsey Curtis
                </span>
                <span
                  class="block text-gray-500 text-theme-xs dark:text-gray-400"
                >
                  Web Designer
                </span>
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Agency Website
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <div class="flex -space-x-2">
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-22.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-23.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-24.jpg" alt="user" />
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p
              class="bg-success-50 text-theme-xs text-success-700 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Active
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">3.9K</p>
          </td>
        </tr>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <td class="px-5 py-4 sm:px-6" colspan="1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-18.jpg" alt="brand" />
              </div>
              <div>
                <span
                  class="block font-medium text-gray-800 text-theme-sm dark:text-white/90"
                >
                  Kaiya George
                </span>
                <span
                  class="block text-gray-500 text-theme-xs dark:text-gray-400"
                >
                  Project Manager
                </span>
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Technology
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <div class="flex -space-x-2">
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-25.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-26.jpg" alt="user" />
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p
              class="bg-warning-50 text-theme-xs text-warning-700 dark:bg-warning-500/15 dark:text-warning-400 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Pending
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">24.9K</p>
          </td>
        </tr>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <td class="px-5 py-4 sm:px-6" colspan="1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-19.jpg" alt="brand" />
              </div>
              <div>
                <span
                  class="block font-medium text-gray-800 text-theme-sm dark:text-white/90"
                >
                  Zain Geidt
                </span>
                <span
                  class="block text-gray-500 text-theme-xs dark:text-gray-400"
                >
                  Content Writer
                </span>
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Blog Writing
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <div class="flex -space-x-2">
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-27.jpg" alt="user" />
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p
              class="bg-success-50 text-theme-xs text-success-700 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Active
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">12.7K</p>
          </td>
        </tr>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <td class="px-5 py-4 sm:px-6" colspan="1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-20.jpg" alt="brand" />
              </div>
              <div>
                <span
                  class="block font-medium text-gray-800 text-theme-sm dark:text-white/90"
                >
                  Abram Schleifer
                </span>
                <span
                  class="block text-gray-500 text-theme-xs dark:text-gray-400"
                >
                  Digital Marketer
                </span>
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Social Media
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <div class="flex -space-x-2">
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-28.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-29.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-30.jpg" alt="user" />
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p
              class="bg-error-50 text-theme-xs text-error-700 dark:bg-error-500/15 dark:text-error-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Cancel
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">2.8K</p>
          </td>
        </tr>
        <tr class="border-b border-gray-100 dark:border-gray-800">
          <td class="px-5 py-4 sm:px-6" colspan="1">
            <div class="flex items-center gap-3">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-21.jpg" alt="brand" />
              </div>
              <div>
                <span
                  class="block font-medium text-gray-800 text-theme-sm dark:text-white/90"
                >
                  Carla George
                </span>
                <span
                  class="block text-gray-500 text-theme-xs dark:text-gray-400"
                >
                  Front-end Developer
                </span>
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Website
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <div class="flex -space-x-2">
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-31.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-32.jpg" alt="user" />
              </div>
              <div
                class="w-6 h-6 overflow-hidden border-2 border-white rounded-full dark:border-gray-900"
              >
                <img src="../../../images/user/user-33.jpg" alt="user" />
              </div>
            </div>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p
              class="bg-success-50 text-theme-xs text-success-700 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Active
            </p>
          </td>
          <td class="px-5 py-4 sm:px-6">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">4.5K</p>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
<!-- ====== Table Six End -->
                </div>
              </div>

              <div
                class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
              >
                <div class="px-5 py-4 sm:px-6 sm:py-5">
                  <h3
                    class="text-base font-medium text-gray-800 dark:text-white/90"
                  >
                    Basic Table 2
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-5 sm:p-6 dark:border-gray-800"
                >
                  <!-- Table Four -->
                  <div
  class="overflow-hidden rounded-2xl border border-gray-200 bg-white pt-4 dark:border-gray-800 dark:bg-white/[0.03]"
>
  <div
    class="flex flex-col gap-5 px-6 mb-4 sm:flex-row sm:items-center sm:justify-between"
  >
    <div>
      <h3 class="text-lg font-semibold text-gray-800 dark:text-white/90">
        Recent Orders
      </h3>
    </div>

    <div class="flex flex-col gap-3 sm:flex-row sm:items-center">
      <form>
        <div class="relative">
          <span
            class="absolute -translate-y-1/2 pointer-events-none top-1/2 left-4"
          >
            <svg
              class="fill-gray-500 dark:fill-gray-400"
              width="20"
              height="20"
              viewBox="0 0 20 20"
              fill="none"
              xmlns="http://www.w3.org/2000/svg"
            >
              <path
                fill-rule="evenodd"
                clip-rule="evenodd"
                d="M3.04199 9.37381C3.04199 5.87712 5.87735 3.04218 9.37533 3.04218C12.8733 3.04218 15.7087 5.87712 15.7087 9.37381C15.7087 12.8705 12.8733 15.7055 9.37533 15.7055C5.87735 15.7055 3.04199 12.8705 3.04199 9.37381ZM9.37533 1.54218C5.04926 1.54218 1.54199 5.04835 1.54199 9.37381C1.54199 13.6993 5.04926 17.2055 9.37533 17.2055C11.2676 17.2055 13.0032 16.5346 14.3572 15.4178L17.1773 18.2381C17.4702 18.531 17.945 18.5311 18.2379 18.2382C18.5308 17.9453 18.5309 17.4704 18.238 17.1775L15.4182 14.3575C16.5367 13.0035 17.2087 11.2671 17.2087 9.37381C17.2087 5.04835 13.7014 1.54218 9.37533 1.54218Z"
                fill=""
              />
            </svg>
          </span>
          <input
            type="text"
            placeholder="Search..."
            class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-10 w-full rounded-lg border border-gray-300 bg-transparent py-2.5 pr-4 pl-[42px] text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden xl:w-[300px] dark:border-gray-700 dark:bg-gray-900 dark:text-white/90 dark:placeholder:text-white/30"
          />
        </div>
      </form>
      <div>
        <button
          class="text-theme-sm shadow-theme-xs inline-flex h-10 items-center gap-2 rounded-lg border border-gray-300 bg-white px-4 py-2.5 font-medium text-gray-700 hover:bg-gray-50 hover:text-gray-800 dark:border-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:hover:bg-white/[0.03] dark:hover:text-gray-200"
        >
          <svg
            class="stroke-current fill-white dark:fill-gray-800"
            width="20"
            height="20"
            viewBox="0 0 20 20"
            fill="none"
            xmlns="http://www.w3.org/2000/svg"
          >
            <path
              d="M2.29004 5.90393H17.7067"
              stroke=""
              stroke-width="1.5"
              stroke-linecap="round"
              stroke-linejoin="round"
            />
            <path
              d="M17.7075 14.0961H2.29085"
              stroke=""
              stroke-width="1.5"
              stroke-linecap="round"
              stroke-linejoin="round"
            />
            <path
              d="M12.0826 3.33331C13.5024 3.33331 14.6534 4.48431 14.6534 5.90414C14.6534 7.32398 13.5024 8.47498 12.0826 8.47498C10.6627 8.47498 9.51172 7.32398 9.51172 5.90415C9.51172 4.48432 10.6627 3.33331 12.0826 3.33331Z"
              fill=""
              stroke=""
              stroke-width="1.5"
            />
            <path
              d="M7.91745 11.525C6.49762 11.525 5.34662 12.676 5.34662 14.0959C5.34661 15.5157 6.49762 16.6667 7.91745 16.6667C9.33728 16.6667 10.4883 15.5157 10.4883 14.0959C10.4883 12.676 9.33728 11.525 7.91745 11.525Z"
              fill=""
              stroke=""
              stroke-width="1.5"
            />
          </svg>

          Filter
        </button>
      </div>
    </div>
  </div>

  <div class="max-w-full overflow-x-auto custom-scrollbar">
    <table class="min-w-full">
      <!-- table header start -->
      <thead
        class="border-gray-100 border-y bg-gray-50 dark:border-gray-800 dark:bg-gray-900"
      >
        <tr>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-500 text-theme-xs dark:text-gray-400"
                  >
                    Deal ID
                  </span>
                </div>
              </div>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Customer
              </p>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Product/Service
              </p>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Deal Value
              </p>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Close Date
              </p>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Status
              </p>
            </div>
          </th>
          <th class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <p
                class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
              >
                Action
              </p>
            </div>
          </th>
        </tr>
      </thead>
      <!-- table header end -->

      <!-- table body start -->
      <tbody class="divide-y divide-gray-100 dark:divide-gray-800">
        <tr>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-700 text-theme-sm dark:text-gray-400"
                  >
                    DE124321
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div
                  class="flex items-center justify-center w-10 h-10 rounded-full bg-brand-100"
                >
                  <span class="text-xs font-semibold text-brand-500"> JD </span>
                </div>
                <div>
                  <span
                    class="text-theme-sm mb-0.5 block font-medium text-gray-700 dark:text-gray-400"
                  >
                    John Doe
                  </span>
                  <span class="text-gray-500 text-theme-sm dark:text-gray-400">
                    <a href="/admin/tail/cdn-cgi/l/emailprotection.do" class="__cf_email__" data-cfemail="513b3e393f35343e11363c30383d7f323e3c">[email&#160;protected]</a>
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                Software License
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                $18,50.34
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                2024-06-15
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Complete
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <svg
                class="cursor-pointer hover:fill-error-500 dark:hover:fill-error-500 fill-gray-700 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.54142 3.7915C6.54142 2.54886 7.54878 1.5415 8.79142 1.5415H11.2081C12.4507 1.5415 13.4581 2.54886 13.4581 3.7915V4.0415H15.6252H16.666C17.0802 4.0415 17.416 4.37729 17.416 4.7915C17.416 5.20572 17.0802 5.5415 16.666 5.5415H16.3752V8.24638V13.2464V16.2082C16.3752 17.4508 15.3678 18.4582 14.1252 18.4582H5.87516C4.63252 18.4582 3.62516 17.4508 3.62516 16.2082V13.2464V8.24638V5.5415H3.3335C2.91928 5.5415 2.5835 5.20572 2.5835 4.7915C2.5835 4.37729 2.91928 4.0415 3.3335 4.0415H4.37516H6.54142V3.7915ZM14.8752 13.2464V8.24638V5.5415H13.4581H12.7081H7.29142H6.54142H5.12516V8.24638V13.2464V16.2082C5.12516 16.6224 5.46095 16.9582 5.87516 16.9582H14.1252C14.5394 16.9582 14.8752 16.6224 14.8752 16.2082V13.2464ZM8.04142 4.0415H11.9581V3.7915C11.9581 3.37729 11.6223 3.0415 11.2081 3.0415H8.79142C8.37721 3.0415 8.04142 3.37729 8.04142 3.7915V4.0415ZM8.3335 7.99984C8.74771 7.99984 9.0835 8.33562 9.0835 8.74984V13.7498C9.0835 14.1641 8.74771 14.4998 8.3335 14.4998C7.91928 14.4998 7.5835 14.1641 7.5835 13.7498V8.74984C7.5835 8.33562 7.91928 7.99984 8.3335 7.99984ZM12.4168 8.74984C12.4168 8.33562 12.081 7.99984 11.6668 7.99984C11.2526 7.99984 10.9168 8.33562 10.9168 8.74984V13.7498C10.9168 14.1641 11.2526 14.4998 11.6668 14.4998C12.081 14.4998 12.4168 14.1641 12.4168 13.7498V8.74984Z"
                  fill=""
                />
              </svg>
            </div>
          </td>
        </tr>
        <tr>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-700 text-theme-sm dark:text-gray-400"
                  >
                    DE124321
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div
                  class="flex h-10 w-10 items-center justify-center rounded-full bg-[#fdf2fa]"
                >
                  <span class="text-xs font-semibold text-[#dd2590]"> KF </span>
                </div>

                <div>
                  <span
                    class="text-theme-sm mb-0.5 block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Kierra Franci
                  </span>
                  <span class="text-gray-500 text-theme-sm dark:text-gray-400">
                    <a href="/admin/tail/cdn-cgi/l/emailprotection.do" class="__cf_email__" data-cfemail="cda6a4a8bfbfac8daaa0aca4a1e3aea2a0">[email&#160;protected]</a>
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                Software License
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                $18,50.34
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                2024-06-15
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Complete
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <svg
                class="cursor-pointer hover:fill-error-500 dark:hover:fill-error-500 fill-gray-700 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.54142 3.7915C6.54142 2.54886 7.54878 1.5415 8.79142 1.5415H11.2081C12.4507 1.5415 13.4581 2.54886 13.4581 3.7915V4.0415H15.6252H16.666C17.0802 4.0415 17.416 4.37729 17.416 4.7915C17.416 5.20572 17.0802 5.5415 16.666 5.5415H16.3752V8.24638V13.2464V16.2082C16.3752 17.4508 15.3678 18.4582 14.1252 18.4582H5.87516C4.63252 18.4582 3.62516 17.4508 3.62516 16.2082V13.2464V8.24638V5.5415H3.3335C2.91928 5.5415 2.5835 5.20572 2.5835 4.7915C2.5835 4.37729 2.91928 4.0415 3.3335 4.0415H4.37516H6.54142V3.7915ZM14.8752 13.2464V8.24638V5.5415H13.4581H12.7081H7.29142H6.54142H5.12516V8.24638V13.2464V16.2082C5.12516 16.6224 5.46095 16.9582 5.87516 16.9582H14.1252C14.5394 16.9582 14.8752 16.6224 14.8752 16.2082V13.2464ZM8.04142 4.0415H11.9581V3.7915C11.9581 3.37729 11.6223 3.0415 11.2081 3.0415H8.79142C8.37721 3.0415 8.04142 3.37729 8.04142 3.7915V4.0415ZM8.3335 7.99984C8.74771 7.99984 9.0835 8.33562 9.0835 8.74984V13.7498C9.0835 14.1641 8.74771 14.4998 8.3335 14.4998C7.91928 14.4998 7.5835 14.1641 7.5835 13.7498V8.74984C7.5835 8.33562 7.91928 7.99984 8.3335 7.99984ZM12.4168 8.74984C12.4168 8.33562 12.081 7.99984 11.6668 7.99984C11.2526 7.99984 10.9168 8.33562 10.9168 8.74984V13.7498C10.9168 14.1641 11.2526 14.4998 11.6668 14.4998C12.081 14.4998 12.4168 14.1641 12.4168 13.7498V8.74984Z"
                  fill=""
                />
              </svg>
            </div>
          </td>
        </tr>
        <tr>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-700 text-theme-sm dark:text-gray-400"
                  >
                    DE124321
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div
                  class="flex h-10 w-10 items-center justify-center rounded-full bg-[#f0f9ff]"
                >
                  <span class="text-xs font-semibold text-[#0086c9]"> EW </span>
                </div>

                <div>
                  <span
                    class="text-theme-sm mb-0.5 block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Emerson Workman
                  </span>
                  <span class="text-gray-500 text-theme-sm dark:text-gray-400">
                    <a href="/admin/tail/cdn-cgi/l/emailprotection.do" class="__cf_email__" data-cfemail="096c646c7b7a6667496e64686065276a6664">[email&#160;protected]</a>
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                Software License
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                $18,50.34
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                2024-06-15
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="bg-warning-50 text-theme-xs text-warning-600 dark:bg-warning-500/15 dark:text-warning-400 rounded-full px-2 py-0.5 font-medium"
              >
                Pending
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <svg
                class="cursor-pointer hover:fill-error-500 dark:hover:fill-error-500 fill-gray-700 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.54142 3.7915C6.54142 2.54886 7.54878 1.5415 8.79142 1.5415H11.2081C12.4507 1.5415 13.4581 2.54886 13.4581 3.7915V4.0415H15.6252H16.666C17.0802 4.0415 17.416 4.37729 17.416 4.7915C17.416 5.20572 17.0802 5.5415 16.666 5.5415H16.3752V8.24638V13.2464V16.2082C16.3752 17.4508 15.3678 18.4582 14.1252 18.4582H5.87516C4.63252 18.4582 3.62516 17.4508 3.62516 16.2082V13.2464V8.24638V5.5415H3.3335C2.91928 5.5415 2.5835 5.20572 2.5835 4.7915C2.5835 4.37729 2.91928 4.0415 3.3335 4.0415H4.37516H6.54142V3.7915ZM14.8752 13.2464V8.24638V5.5415H13.4581H12.7081H7.29142H6.54142H5.12516V8.24638V13.2464V16.2082C5.12516 16.6224 5.46095 16.9582 5.87516 16.9582H14.1252C14.5394 16.9582 14.8752 16.6224 14.8752 16.2082V13.2464ZM8.04142 4.0415H11.9581V3.7915C11.9581 3.37729 11.6223 3.0415 11.2081 3.0415H8.79142C8.37721 3.0415 8.04142 3.37729 8.04142 3.7915V4.0415ZM8.3335 7.99984C8.74771 7.99984 9.0835 8.33562 9.0835 8.74984V13.7498C9.0835 14.1641 8.74771 14.4998 8.3335 14.4998C7.91928 14.4998 7.5835 14.1641 7.5835 13.7498V8.74984C7.5835 8.33562 7.91928 7.99984 8.3335 7.99984ZM12.4168 8.74984C12.4168 8.33562 12.081 7.99984 11.6668 7.99984C11.2526 7.99984 10.9168 8.33562 10.9168 8.74984V13.7498C10.9168 14.1641 11.2526 14.4998 11.6668 14.4998C12.081 14.4998 12.4168 14.1641 12.4168 13.7498V8.74984Z"
                  fill=""
                />
              </svg>
            </div>
          </td>
        </tr>
        <tr>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-700 text-theme-sm dark:text-gray-400"
                  >
                    DE124321
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div
                  class="flex h-10 w-10 items-center justify-center rounded-full bg-[#fff6ed]"
                >
                  <span class="text-xs font-semibold text-[#ec4a0a]"> CP </span>
                </div>

                <div>
                  <span
                    class="text-theme-sm mb-0.5 block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Chance Philips
                  </span>
                  <span class="text-gray-500 text-theme-sm dark:text-gray-400">
                    <a href="/admin/tail/cdn-cgi/l/emailprotection.do" class="__cf_email__" data-cfemail="dfbcb7beb1bcba9fb8b2beb6b3f1bcb0b2">[email&#160;protected]</a>
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                Software License
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                $18,50.34
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                2024-06-15
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Complete
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <svg
                class="cursor-pointer hover:fill-error-500 dark:hover:fill-error-500 fill-gray-700 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.54142 3.7915C6.54142 2.54886 7.54878 1.5415 8.79142 1.5415H11.2081C12.4507 1.5415 13.4581 2.54886 13.4581 3.7915V4.0415H15.6252H16.666C17.0802 4.0415 17.416 4.37729 17.416 4.7915C17.416 5.20572 17.0802 5.5415 16.666 5.5415H16.3752V8.24638V13.2464V16.2082C16.3752 17.4508 15.3678 18.4582 14.1252 18.4582H5.87516C4.63252 18.4582 3.62516 17.4508 3.62516 16.2082V13.2464V8.24638V5.5415H3.3335C2.91928 5.5415 2.5835 5.20572 2.5835 4.7915C2.5835 4.37729 2.91928 4.0415 3.3335 4.0415H4.37516H6.54142V3.7915ZM14.8752 13.2464V8.24638V5.5415H13.4581H12.7081H7.29142H6.54142H5.12516V8.24638V13.2464V16.2082C5.12516 16.6224 5.46095 16.9582 5.87516 16.9582H14.1252C14.5394 16.9582 14.8752 16.6224 14.8752 16.2082V13.2464ZM8.04142 4.0415H11.9581V3.7915C11.9581 3.37729 11.6223 3.0415 11.2081 3.0415H8.79142C8.37721 3.0415 8.04142 3.37729 8.04142 3.7915V4.0415ZM8.3335 7.99984C8.74771 7.99984 9.0835 8.33562 9.0835 8.74984V13.7498C9.0835 14.1641 8.74771 14.4998 8.3335 14.4998C7.91928 14.4998 7.5835 14.1641 7.5835 13.7498V8.74984C7.5835 8.33562 7.91928 7.99984 8.3335 7.99984ZM12.4168 8.74984C12.4168 8.33562 12.081 7.99984 11.6668 7.99984C11.2526 7.99984 10.9168 8.33562 10.9168 8.74984V13.7498C10.9168 14.1641 11.2526 14.4998 11.6668 14.4998C12.081 14.4998 12.4168 14.1641 12.4168 13.7498V8.74984Z"
                  fill=""
                />
              </svg>
            </div>
          </td>
        </tr>
        <tr>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div x-data="{checked: false}" class="flex items-center gap-3">
                <div
                  @click="checked = !checked"
                  class="flex h-5 w-5 cursor-pointer items-center justify-center rounded-md border-[1.25px]"
                  :class="checked ? 'border-brand-500 dark:border-brand-500 bg-brand-500' : 'bg-white dark:bg-white/0 border-gray-300 dark:border-gray-700' "
                >
                  <svg
                    :class="checked ? 'block' : 'hidden'"
                    width="14"
                    height="14"
                    viewBox="0 0 14 14"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      d="M11.6668 3.5L5.25016 9.91667L2.3335 7"
                      stroke="white"
                      stroke-width="1.94437"
                      stroke-linecap="round"
                      stroke-linejoin="round"
                    />
                  </svg>
                </div>
                <div>
                  <span
                    class="block font-medium text-gray-700 text-theme-sm dark:text-gray-400"
                  >
                    DE124321
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div
                  class="flex items-center justify-center w-10 h-10 rounded-full bg-success-50"
                >
                  <span class="text-xs font-semibold text-success-600">
                    TG
                  </span>
                </div>

                <div>
                  <span
                    class="text-theme-sm mb-0.5 block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Terry Geidt
                  </span>
                  <span class="text-gray-500 text-theme-sm dark:text-gray-400">
                    <a href="/admin/tail/cdn-cgi/l/emailprotection.do" class="__cf_email__" data-cfemail="0e7a6b7c7c774e69636f6762206d6163">[email&#160;protected]</a>
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                Software License
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                $18,50.34
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                2024-06-15
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Complete
              </p>
            </div>
          </td>
          <td class="px-6 py-3 whitespace-nowrap">
            <div class="flex items-center justify-center">
              <svg
                class="cursor-pointer hover:fill-error-500 dark:hover:fill-error-500 fill-gray-700 dark:fill-gray-400"
                width="20"
                height="20"
                viewBox="0 0 20 20"
                fill="none"
                xmlns="http://www.w3.org/2000/svg"
              >
                <path
                  fill-rule="evenodd"
                  clip-rule="evenodd"
                  d="M6.54142 3.7915C6.54142 2.54886 7.54878 1.5415 8.79142 1.5415H11.2081C12.4507 1.5415 13.4581 2.54886 13.4581 3.7915V4.0415H15.6252H16.666C17.0802 4.0415 17.416 4.37729 17.416 4.7915C17.416 5.20572 17.0802 5.5415 16.666 5.5415H16.3752V8.24638V13.2464V16.2082C16.3752 17.4508 15.3678 18.4582 14.1252 18.4582H5.87516C4.63252 18.4582 3.62516 17.4508 3.62516 16.2082V13.2464V8.24638V5.5415H3.3335C2.91928 5.5415 2.5835 5.20572 2.5835 4.7915C2.5835 4.37729 2.91928 4.0415 3.3335 4.0415H4.37516H6.54142V3.7915ZM14.8752 13.2464V8.24638V5.5415H13.4581H12.7081H7.29142H6.54142H5.12516V8.24638V13.2464V16.2082C5.12516 16.6224 5.46095 16.9582 5.87516 16.9582H14.1252C14.5394 16.9582 14.8752 16.6224 14.8752 16.2082V13.2464ZM8.04142 4.0415H11.9581V3.7915C11.9581 3.37729 11.6223 3.0415 11.2081 3.0415H8.79142C8.37721 3.0415 8.04142 3.37729 8.04142 3.7915V4.0415ZM8.3335 7.99984C8.74771 7.99984 9.0835 8.33562 9.0835 8.74984V13.7498C9.0835 14.1641 8.74771 14.4998 8.3335 14.4998C7.91928 14.4998 7.5835 14.1641 7.5835 13.7498V8.74984C7.5835 8.33562 7.91928 7.99984 8.3335 7.99984ZM12.4168 8.74984C12.4168 8.33562 12.081 7.99984 11.6668 7.99984C11.2526 7.99984 10.9168 8.33562 10.9168 8.74984V13.7498C10.9168 14.1641 11.2526 14.4998 11.6668 14.4998C12.081 14.4998 12.4168 14.1641 12.4168 13.7498V8.74984Z"
                  fill=""
                />
              </svg>
            </div>
          </td>
        </tr>
      </tbody>
      <!-- table body end -->
    </table>
  </div>
</div>
<!-- Table Four -->
                </div>
              </div>

              <div
                class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
              >
                <div class="px-5 py-4 sm:px-6 sm:py-5">
                  <h3
                    class="text-base font-medium text-gray-800 dark:text-white/90"
                  >
                    Basic Table 3
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-5 sm:p-6 dark:border-gray-800"
                >
                  <!-- Table Five -->
                  <div
  class="rounded-2xl border border-gray-200 bg-white pt-4 dark:border-gray-800 dark:bg-white/[0.03]"
>
  <div
    class="mb-4 flex flex-col gap-2 px-5 sm:flex-row sm:items-center sm:justify-between sm:px-6"
  >
    <div>
      <h3 class="text-lg font-semibold text-gray-800 dark:text-white/90">
        Latest Transactions
      </h3>
    </div>

    <div class="flex flex-col gap-3 sm:flex-row sm:items-center">
      <form>
        <div class="relative">
          <span
            class="pointer-events-none absolute top-1/2 left-4 -translate-y-1/2"
          >
            <svg
              class="fill-gray-500 dark:fill-gray-400"
              width="20"
              height="20"
              viewBox="0 0 20 20"
              fill="none"
              xmlns="http://www.w3.org/2000/svg"
            >
              <path
                fill-rule="evenodd"
                clip-rule="evenodd"
                d="M3.04199 9.37381C3.04199 5.87712 5.87735 3.04218 9.37533 3.04218C12.8733 3.04218 15.7087 5.87712 15.7087 9.37381C15.7087 12.8705 12.8733 15.7055 9.37533 15.7055C5.87735 15.7055 3.04199 12.8705 3.04199 9.37381ZM9.37533 1.54218C5.04926 1.54218 1.54199 5.04835 1.54199 9.37381C1.54199 13.6993 5.04926 17.2055 9.37533 17.2055C11.2676 17.2055 13.0032 16.5346 14.3572 15.4178L17.1773 18.2381C17.4702 18.531 17.945 18.5311 18.2379 18.2382C18.5308 17.9453 18.5309 17.4704 18.238 17.1775L15.4182 14.3575C16.5367 13.0035 17.2087 11.2671 17.2087 9.37381C17.2087 5.04835 13.7014 1.54218 9.37533 1.54218Z"
                fill=""
              />
            </svg>
          </span>
          <input
            type="text"
            placeholder="Search..."
            class="dark:bg-dark-900 shadow-theme-xs focus:border-brand-300 focus:ring-brand-500/10 dark:focus:border-brand-800 h-[42px] w-full rounded-lg border border-gray-300 bg-transparent py-2.5 pr-4 pl-[42px] text-sm text-gray-800 placeholder:text-gray-400 focus:ring-3 focus:outline-hidden xl:w-[300px] dark:border-gray-700 dark:bg-gray-900 dark:text-white/90 dark:placeholder:text-white/30"
          />
        </div>
      </form>
    </div>
  </div>

  <div
    class="custom-scrollbar max-w-full overflow-x-auto overflow-y-visible px-5 sm:px-6"
  >
    <table class="min-w-full">
      <thead class="border-y border-gray-100 py-3 dark:border-gray-800">
        <th class="py-3 pr-5 font-normal whitespace-nowrap sm:pr-6">
          <div class="flex items-center">
            <p class="text-theme-sm text-gray-500 dark:text-gray-400">Name</p>
          </div>
        </th>
        <th class="px-5 py-3 font-normal whitespace-nowrap sm:px-6">
          <div class="flex items-center">
            <p class="text-theme-sm text-gray-500 dark:text-gray-400">Date</p>
          </div>
        </th>
        <th class="px-5 py-3 font-normal whitespace-nowrap sm:px-6">
          <div class="flex items-center">
            <p class="text-theme-sm text-gray-500 dark:text-gray-400">Price</p>
          </div>
        </th>
        <th class="px-5 py-3 font-normal whitespace-nowrap sm:px-6">
          <div class="flex items-center">
            <p class="text-theme-sm text-gray-500 dark:text-gray-400">
              Category
            </p>
          </div>
        </th>
        <th class="px-5 py-3 font-normal whitespace-nowrap sm:px-6">
          <div class="flex items-center">
            <p class="text-theme-sm text-gray-500 dark:text-gray-400">Status</p>
          </div>
        </th>
      </thead>
      <tbody class="divide-y divide-gray-100 dark:divide-gray-800">
        <tr>
          <td class="py-3 pr-5 whitespace-nowrap sm:pr-5">
            <div class="col-span-3 flex items-center">
              <div class="flex items-center gap-3">
                <div class="h-8 w-8">
                  <img src="../../../images/brand/brand-08.svg" alt="brand" />
                </div>

                <div>
                  <span
                    class="text-theme-sm block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Bought PYPL
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Nov 23, 01:00 PM
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                $2,567.88
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Finance
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Success
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center justify-center">
              <div x-data="dropdown()" class="relative">
                <button
                  @click="toggle"
                  class="text-gray-500 dark:text-gray-400"
                >
                  <svg
                    class="fill-current"
                    width="24"
                    height="24"
                    viewBox="0 0 24 24"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      fill-rule="evenodd"
                      clip-rule="evenodd"
                      d="M5.99902 10.245C6.96552 10.245 7.74902 11.0285 7.74902 11.995V12.005C7.74902 12.9715 6.96552 13.755 5.99902 13.755C5.03253 13.755 4.24902 12.9715 4.24902 12.005V11.995C4.24902 11.0285 5.03253 10.245 5.99902 10.245ZM17.999 10.245C18.9655 10.245 19.749 11.0285 19.749 11.995V12.005C19.749 12.9715 18.9655 13.755 17.999 13.755C17.0325 13.755 16.249 12.9715 16.249 12.005V11.995C16.249 11.0285 17.0325 10.245 17.999 10.245ZM13.749 11.995C13.749 11.0285 12.9655 10.245 11.999 10.245C11.0325 10.245 10.249 11.0285 10.249 11.995V12.005C10.249 12.9715 11.0325 13.755 11.999 13.755C12.9655 13.755 13.749 12.9715 13.749 12.005V11.995Z"
                      fill=""
                    />
                  </svg>
                </button>
                <div
                  x-show="open"
                  @click.outside="open = false"
                  class="shadow-theme-lg dark:bg-gray-dark fixed w-40 space-y-1 rounded-2xl border border-gray-200 bg-white p-2 dark:border-gray-800"
                  x-ref="dropdown"
                >
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    View More
                  </button>
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    Delete
                  </button>
                </div>
              </div>
            </div>
          </td>
        </tr>
        <tr>
          <td class="py-3 pr-5 whitespace-nowrap sm:pr-6">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div class="h-8 w-8">
                  <img src="../../../images/brand/brand-07.svg" alt="brand" />
                </div>

                <div>
                  <span
                    class="text-theme-sm block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Bought AAPL
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Nov 22, 09:00 PM
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                $2,567.88
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Technology
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p
                class="bg-warning-50 text-theme-xs text-warning-600 dark:bg-warning-500/15 dark:text-warning-400 rounded-full px-2 py-0.5 font-medium"
              >
                Pending
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center justify-center">
              <div x-data="dropdown()" class="relative">
                <button
                  @click="toggle"
                  class="text-gray-500 dark:text-gray-400"
                >
                  <svg
                    class="fill-current"
                    width="24"
                    height="24"
                    viewBox="0 0 24 24"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      fill-rule="evenodd"
                      clip-rule="evenodd"
                      d="M5.99902 10.245C6.96552 10.245 7.74902 11.0285 7.74902 11.995V12.005C7.74902 12.9715 6.96552 13.755 5.99902 13.755C5.03253 13.755 4.24902 12.9715 4.24902 12.005V11.995C4.24902 11.0285 5.03253 10.245 5.99902 10.245ZM17.999 10.245C18.9655 10.245 19.749 11.0285 19.749 11.995V12.005C19.749 12.9715 18.9655 13.755 17.999 13.755C17.0325 13.755 16.249 12.9715 16.249 12.005V11.995C16.249 11.0285 17.0325 10.245 17.999 10.245ZM13.749 11.995C13.749 11.0285 12.9655 10.245 11.999 10.245C11.0325 10.245 10.249 11.0285 10.249 11.995V12.005C10.249 12.9715 11.0325 13.755 11.999 13.755C12.9655 13.755 13.749 12.9715 13.749 12.005V11.995Z"
                      fill=""
                    />
                  </svg>
                </button>
                <div
                  x-show="open"
                  @click.outside="open = false"
                  class="shadow-theme-lg dark:bg-gray-dark fixed w-40 space-y-1 rounded-2xl border border-gray-200 bg-white p-2 dark:border-gray-800"
                  x-ref="dropdown"
                >
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    View More
                  </button>
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    Delete
                  </button>
                </div>
              </div>
            </div>
          </td>
        </tr>
        <tr>
          <td class="py-3 pr-5 whitespace-nowrap sm:pr-6">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div class="h-8 w-8">
                  <img src="../../../images/brand/brand-15.svg" alt="brand" />
                </div>

                <div>
                  <span
                    class="text-theme-sm block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Sell KKST
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Oct 12, 03:54 PM
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                $6,754.99
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Finance
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="col-span-1 flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Success
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center justify-center">
              <div x-data="dropdown()" class="relative">
                <button
                  @click="toggle"
                  class="text-gray-500 dark:text-gray-400"
                >
                  <svg
                    class="fill-current"
                    width="24"
                    height="24"
                    viewBox="0 0 24 24"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      fill-rule="evenodd"
                      clip-rule="evenodd"
                      d="M5.99902 10.245C6.96552 10.245 7.74902 11.0285 7.74902 11.995V12.005C7.74902 12.9715 6.96552 13.755 5.99902 13.755C5.03253 13.755 4.24902 12.9715 4.24902 12.005V11.995C4.24902 11.0285 5.03253 10.245 5.99902 10.245ZM17.999 10.245C18.9655 10.245 19.749 11.0285 19.749 11.995V12.005C19.749 12.9715 18.9655 13.755 17.999 13.755C17.0325 13.755 16.249 12.9715 16.249 12.005V11.995C16.249 11.0285 17.0325 10.245 17.999 10.245ZM13.749 11.995C13.749 11.0285 12.9655 10.245 11.999 10.245C11.0325 10.245 10.249 11.0285 10.249 11.995V12.005C10.249 12.9715 11.0325 13.755 11.999 13.755C12.9655 13.755 13.749 12.9715 13.749 12.005V11.995Z"
                      fill=""
                    />
                  </svg>
                </button>
                <div
                  x-show="open"
                  @click.outside="open = false"
                  class="shadow-theme-lg dark:bg-gray-dark fixed w-40 space-y-1 rounded-2xl border border-gray-200 bg-white p-2 dark:border-gray-800"
                  x-ref="dropdown"
                >
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    View More
                  </button>
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    Delete
                  </button>
                </div>
              </div>
            </div>
          </td>
        </tr>
        <tr>
          <td class="py-3 pr-5 whitespace-nowrap sm:pr-6">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div class="h-8 w-8">
                  <img src="../../../images/brand/brand-02.svg" alt="brand" />
                </div>

                <div>
                  <span
                    class="text-theme-sm block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Bought FB
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Sep 09, 02:00 AM
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                $1,445.41
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Social mendia
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="col-span-1 flex items-center">
              <p
                class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 rounded-full px-2 py-0.5 font-medium"
              >
                Success
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center justify-center">
              <div x-data="dropdown()" class="relative">
                <button
                  @click="toggle"
                  class="text-gray-500 dark:text-gray-400"
                >
                  <svg
                    class="fill-current"
                    width="24"
                    height="24"
                    viewBox="0 0 24 24"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      fill-rule="evenodd"
                      clip-rule="evenodd"
                      d="M5.99902 10.245C6.96552 10.245 7.74902 11.0285 7.74902 11.995V12.005C7.74902 12.9715 6.96552 13.755 5.99902 13.755C5.03253 13.755 4.24902 12.9715 4.24902 12.005V11.995C4.24902 11.0285 5.03253 10.245 5.99902 10.245ZM17.999 10.245C18.9655 10.245 19.749 11.0285 19.749 11.995V12.005C19.749 12.9715 18.9655 13.755 17.999 13.755C17.0325 13.755 16.249 12.9715 16.249 12.005V11.995C16.249 11.0285 17.0325 10.245 17.999 10.245ZM13.749 11.995C13.749 11.0285 12.9655 10.245 11.999 10.245C11.0325 10.245 10.249 11.0285 10.249 11.995V12.005C10.249 12.9715 11.0325 13.755 11.999 13.755C12.9655 13.755 13.749 12.9715 13.749 12.005V11.995Z"
                      fill=""
                    />
                  </svg>
                </button>
                <div
                  x-show="open"
                  @click.outside="open = false"
                  class="shadow-theme-lg dark:bg-gray-dark fixed w-40 space-y-1 rounded-2xl border border-gray-200 bg-white p-2 dark:border-gray-800"
                  x-ref="dropdown"
                >
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    View More
                  </button>
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    Delete
                  </button>
                </div>
              </div>
            </div>
          </td>
        </tr>
        <tr>
          <td class="py-3 pr-5 whitespace-nowrap sm:pr-6">
            <div class="flex items-center">
              <div class="flex items-center gap-3">
                <div class="h-8 w-8">
                  <img src="../../../images/brand/brand-10.svg" alt="brand" />
                </div>

                <div>
                  <span
                    class="text-theme-sm block font-medium text-gray-700 dark:text-gray-400"
                  >
                    Sell AMZN
                  </span>
                </div>
              </div>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                Feb 35, 08:00 PM
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                $5,698.55
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center">
              <p class="text-theme-sm text-gray-700 dark:text-gray-400">
                E-commerce
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="col-span-1 flex items-center">
              <p
                class="bg-error-50 text-theme-xs text-error-600 dark:bg-error-500/15 dark:text-error-500 rounded-full px-2 py-0.5 font-medium"
              >
                Failed
              </p>
            </div>
          </td>
          <td class="px-5 py-3 whitespace-nowrap sm:px-6">
            <div class="flex items-center justify-center">
              <div x-data="dropdown()" class="relative">
                <button
                  @click="toggle"
                  class="text-gray-500 dark:text-gray-400"
                >
                  <svg
                    class="fill-current"
                    width="24"
                    height="24"
                    viewBox="0 0 24 24"
                    fill="none"
                    xmlns="http://www.w3.org/2000/svg"
                  >
                    <path
                      fill-rule="evenodd"
                      clip-rule="evenodd"
                      d="M5.99902 10.245C6.96552 10.245 7.74902 11.0285 7.74902 11.995V12.005C7.74902 12.9715 6.96552 13.755 5.99902 13.755C5.03253 13.755 4.24902 12.9715 4.24902 12.005V11.995C4.24902 11.0285 5.03253 10.245 5.99902 10.245ZM17.999 10.245C18.9655 10.245 19.749 11.0285 19.749 11.995V12.005C19.749 12.9715 18.9655 13.755 17.999 13.755C17.0325 13.755 16.249 12.9715 16.249 12.005V11.995C16.249 11.0285 17.0325 10.245 17.999 10.245ZM13.749 11.995C13.749 11.0285 12.9655 10.245 11.999 10.245C11.0325 10.245 10.249 11.0285 10.249 11.995V12.005C10.249 12.9715 11.0325 13.755 11.999 13.755C12.9655 13.755 13.749 12.9715 13.749 12.005V11.995Z"
                      fill=""
                    />
                  </svg>
                </button>
                <div
                  x-show="open"
                  @click.outside="open = false"
                  class="shadow-theme-lg dark:bg-gray-dark fixed w-40 space-y-1 rounded-2xl border border-gray-200 bg-white p-2 dark:border-gray-800"
                  x-ref="dropdown"
                >
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    View More
                  </button>
                  <button
                    class="text-theme-xs flex w-full rounded-lg px-3 py-2 text-left font-medium text-gray-500 hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
                  >
                    Delete
                  </button>
                </div>
              </div>
            </div>
          </td>
        </tr>
      </tbody>
    </table>
  </div>

  <div class="border-t border-gray-200 px-6 py-4 dark:border-gray-800">
    <div class="flex items-center justify-between">
      <button
        class="text-theme-sm shadow-theme-xs flex items-center gap-2 rounded-lg border border-gray-300 bg-white px-2 py-2 font-medium text-gray-700 hover:bg-gray-50 hover:text-gray-800 sm:px-3.5 dark:border-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:hover:bg-white/[0.03] dark:hover:text-gray-200"
      >
        <svg
          class="fill-current"
          width="20"
          height="20"
          viewBox="0 0 20 20"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            d="M2.58301 9.99868C2.58272 10.1909 2.65588 10.3833 2.80249 10.53L7.79915 15.5301C8.09194 15.8231 8.56682 15.8233 8.85981 15.5305C9.15281 15.2377 9.15297 14.7629 8.86018 14.4699L5.14009 10.7472L16.6675 10.7472C17.0817 10.7472 17.4175 10.4114 17.4175 9.99715C17.4175 9.58294 17.0817 9.24715 16.6675 9.24715L5.14554 9.24715L8.86017 5.53016C9.15297 5.23717 9.15282 4.7623 8.85983 4.4695C8.56684 4.1767 8.09197 4.17685 7.79917 4.46984L2.84167 9.43049C2.68321 9.568 2.58301 9.77087 2.58301 9.99715C2.58301 9.99766 2.58301 9.99817 2.58301 9.99868Z"
            fill=""
          />
        </svg>

        <span class="hidden sm:inline"> Previous </span>
      </button>

      <span
        class="block text-sm font-medium text-gray-700 sm:hidden dark:text-gray-400"
      >
        Page 1 of 10
      </span>

      <ul class="hidden items-center gap-0.5 sm:flex">
        <li>
          <a
            href="#"
            class="bg-brand-500/[0.08] text-theme-sm text-brand-500 hover:bg-brand-500/[0.08] hover:text-brand-500 dark:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium"
          >
            1
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            2
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            3
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            ...
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            8
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            9
          </a>
        </li>

        <li>
          <a
            href="#"
            class="text-theme-sm hover:bg-brand-500/[0.08] hover:text-brand-500 dark:hover:text-brand-500 flex h-10 w-10 items-center justify-center rounded-lg font-medium text-gray-700 dark:text-gray-400"
          >
            10
          </a>
        </li>
      </ul>

      <button
        class="text-theme-sm shadow-theme-xs flex items-center gap-2 rounded-lg border border-gray-300 bg-white px-2 py-2 font-medium text-gray-700 hover:bg-gray-50 hover:text-gray-800 sm:px-3.5 dark:border-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:hover:bg-white/[0.03] dark:hover:text-gray-200"
      >
        <span class="hidden sm:inline"> Next </span>

        <svg
          class="fill-current"
          width="20"
          height="20"
          viewBox="0 0 20 20"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            d="M17.4175 9.9986C17.4178 10.1909 17.3446 10.3832 17.198 10.53L12.2013 15.5301C11.9085 15.8231 11.4337 15.8233 11.1407 15.5305C10.8477 15.2377 10.8475 14.7629 11.1403 14.4699L14.8604 10.7472L3.33301 10.7472C2.91879 10.7472 2.58301 10.4114 2.58301 9.99715C2.58301 9.58294 2.91879 9.24715 3.33301 9.24715L14.8549 9.24715L11.1403 5.53016C10.8475 5.23717 10.8477 4.7623 11.1407 4.4695C11.4336 4.1767 11.9085 4.17685 12.2013 4.46984L17.1588 9.43049C17.3173 9.568 17.4175 9.77087 17.4175 9.99715C17.4175 9.99763 17.4175 9.99812 17.4175 9.9986Z"
            fill=""
          />
        </svg>
      </button>
    </div>
  </div>
</div>
<!-- Table Five -->
                </div>
              </div>

              <div
                class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
              >
                <div class="px-5 py-4 sm:px-6 sm:py-5">
                  <h3
                    class="text-base font-medium text-gray-800 dark:text-white/90"
                  >
                    Basic Table 4
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-5 sm:p-6 dark:border-gray-800"
                >
                  <!-- ====== Table Three Start -->
                  <div
  class="overflow-hidden rounded-2xl border border-gray-200 bg-white px-5 pt-4 pb-3 sm:px-6 dark:border-gray-800 dark:bg-white/[0.03]"
>
  <div class="flex justify-between gap-2 mb-4 sm:items-center">
    <div>
      <h3 class="text-lg font-semibold text-gray-800 dark:text-white/90">
        Featured Campaigns
      </h3>
    </div>

    <div x-data="{openDropDown: false}" class="relative">
      <button
        @click="openDropDown = !openDropDown"
        :class="openDropDown ? 'text-gray-700 dark:text-white' : 'text-gray-400 hover:text-gray-700 dark:hover:text-white'"
      >
        <svg
          class="fill-current"
          width="24"
          height="24"
          viewBox="0 0 24 24"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            fill-rule="evenodd"
            clip-rule="evenodd"
            d="M10.2441 6C10.2441 5.0335 11.0276 4.25 11.9941 4.25H12.0041C12.9706 4.25 13.7541 5.0335 13.7541 6C13.7541 6.9665 12.9706 7.75 12.0041 7.75H11.9941C11.0276 7.75 10.2441 6.9665 10.2441 6ZM10.2441 18C10.2441 17.0335 11.0276 16.25 11.9941 16.25H12.0041C12.9706 16.25 13.7541 17.0335 13.7541 18C13.7541 18.9665 12.9706 19.75 12.0041 19.75H11.9941C11.0276 19.75 10.2441 18.9665 10.2441 18ZM11.9941 10.25C11.0276 10.25 10.2441 11.0335 10.2441 12C10.2441 12.9665 11.0276 13.75 11.9941 13.75H12.0041C12.9706 13.75 13.7541 12.9665 13.7541 12C13.7541 11.0335 12.9706 10.25 12.0041 10.25H11.9941Z"
            fill=""
          />
        </svg>
      </button>
      <div
        x-show="openDropDown"
        @click.outside="openDropDown = false"
        class="absolute right-0 z-40 w-40 p-2 space-y-1 bg-white border border-gray-200 shadow-theme-lg dark:bg-gray-dark top-full rounded-2xl dark:border-gray-800"
      >
        <button
          class="flex w-full px-3 py-2 font-medium text-left text-gray-500 rounded-lg text-theme-xs hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
        >
          View More
        </button>
        <button
          class="flex w-full px-3 py-2 font-medium text-left text-gray-500 rounded-lg text-theme-xs hover:bg-gray-100 hover:text-gray-700 dark:text-gray-400 dark:hover:bg-white/5 dark:hover:text-gray-300"
        >
          Delete
        </button>
      </div>
    </div>
  </div>

  <div class="max-w-full overflow-x-auto custom-scrollbar">
    <table class="w-full">
      <thead>
        <tr class="border-gray-100 border-y dark:border-gray-800">
          <th class="py-3 font-normal text-left">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Creator
            </p>
          </th>
          <th class="py-3 font-normal text-left">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Campaign
            </p>
          </th>
          <th class="py-3 font-normal text-left">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">Status</p>
          </th>
        </tr>
      </thead>
      <tbody class="divide-y divide-gray-100 dark:divide-gray-800">
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-01.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  Wilson Gouse
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-01.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Grow your brand by...
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Success
            </p>
          </td>
        </tr>
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-02.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  Terry Franci
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-02.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Make Better Ideas...
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-warning-50 text-theme-xs text-warning-600 dark:bg-warning-500/15 inline-block rounded-full px-2 py-0.5 font-medium dark:text-orange-400"
            >
              Pending
            </p>
          </td>
        </tr>
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-03.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  Alena Franci
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-03.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Increase your website tra...
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Success
            </p>
          </td>
        </tr>
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-04.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  Jocelyn Kenter
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-04.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Digital Marketing that...
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-error-50 text-theme-xs text-error-600 dark:bg-error-500/15 dark:text-error-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Failed
            </p>
          </td>
        </tr>
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-05.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  Brandon Philips
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-02.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Self branding
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Success
            </p>
          </td>
        </tr>
        <tr>
          <td class="py-3" colspan="1">
            <div class="flex items-center gap-[18px]">
              <div class="w-10 h-10 overflow-hidden rounded-full">
                <img src="../../../images/user/user-06.jpg" alt="user" />
              </div>
              <div>
                <p class="text-gray-700 text-theme-sm dark:text-gray-400">
                  James Lipshutz
                </p>
              </div>
            </div>
          </td>
          <td class="py-3">
            <div class="flex items-center w-full gap-5">
              <div class="w-full max-w-8">
                <img src="../../../images/brand/brand-03.svg" alt="brand" />
              </div>
              <div class="truncate">
                <p
                  class="text-theme-sm mb-0.5 truncate font-medium text-gray-700 dark:text-gray-400"
                >
                  Increase your website tra...
                </p>
                <span class="text-gray-500 text-theme-xs dark:text-gray-400">
                  Ads campaign
                </span>
              </div>
            </div>
          </td>
          <td class="py-3">
            <p
              class="bg-success-50 text-theme-xs text-success-600 dark:bg-success-500/15 dark:text-success-500 inline-block rounded-full px-2 py-0.5 font-medium"
            >
              Success
            </p>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
<!-- ====== Table Three End -->
                </div>
              </div>

              <div
                class="rounded-2xl border border-gray-200 bg-white dark:border-gray-800 dark:bg-white/[0.03]"
              >
                <div class="px-5 py-4 sm:px-6 sm:py-5">
                  <h3
                    class="text-base font-medium text-gray-800 dark:text-white/90"
                  >
                    Basic Table 5
                  </h3>
                </div>
                <div
                  class="border-t border-gray-100 p-5 sm:p-6 dark:border-gray-800"
                >
                  <!-- ====== Table Two Start -->
                  <div
  class="overflow-hidden rounded-2xl border border-gray-200 bg-white pt-4 dark:border-gray-800 dark:bg-white/[0.03]"
>
  <div
    class="flex flex-col gap-4 px-6 mb-4 sm:flex-row sm:items-center sm:justify-between"
  >
    <div>
      <h3 class="text-lg font-semibold text-gray-800 dark:text-white/90">
        Recent Orders
      </h3>
    </div>

    <div class="flex items-center gap-3">
      <button
        class="text-theme-sm shadow-theme-xs inline-flex items-center gap-2 rounded-lg border border-gray-300 bg-white px-4 py-3 font-medium text-gray-700 hover:bg-gray-50 hover:text-gray-800 dark:border-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:hover:bg-white/[0.03] dark:hover:text-gray-200"
      >
        <svg
          class="stroke-current fill-white dark:fill-gray-800"
          width="20"
          height="20"
          viewBox="0 0 20 20"
          fill="none"
          xmlns="http://www.w3.org/2000/svg"
        >
          <path
            d="M2.29004 5.90393H17.7067"
            stroke=""
            stroke-width="1.5"
            stroke-linecap="round"
            stroke-linejoin="round"
          />
          <path
            d="M17.7075 14.0961H2.29085"
            stroke=""
            stroke-width="1.5"
            stroke-linecap="round"
            stroke-linejoin="round"
          />
          <path
            d="M12.0826 3.33331C13.5024 3.33331 14.6534 4.48431 14.6534 5.90414C14.6534 7.32398 13.5024 8.47498 12.0826 8.47498C10.6627 8.47498 9.51172 7.32398 9.51172 5.90415C9.51172 4.48432 10.6627 3.33331 12.0826 3.33331Z"
            fill=""
            stroke=""
            stroke-width="1.5"
          />
          <path
            d="M7.91745 11.525C6.49762 11.525 5.34662 12.676 5.34662 14.0959C5.34661 15.5157 6.49762 16.6667 7.91745 16.6667C9.33728 16.6667 10.4883 15.5157 10.4883 14.0959C10.4883 12.676 9.33728 11.525 7.91745 11.525Z"
            fill=""
            stroke=""
            stroke-width="1.5"
          />
        </svg>

        Filter
      </button>

      <button
        class="text-theme-sm shadow-theme-xs inline-flex items-center gap-2 rounded-lg border border-gray-300 bg-white px-4 py-3 font-medium text-gray-700 hover:bg-gray-50 hover:text-gray-800 dark:border-gray-700 dark:bg-gray-800 dark:text-gray-400 dark:hover:bg-white/[0.03] dark:hover:text-gray-200"
      >
        See all
      </button>
    </div>
  </div>

  <div class="max-w-full overflow-x-auto custom-scrollbar">
    <table class="w-full">
      <thead>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <th class="px-6 py-3 text-left">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Products
            </p>
          </th>
          <th class="px-6 py-3 text-left">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Category
            </p>
          </th>
          <th class="px-6 py-3 text-left">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Country
            </p>
          </th>
          <th class="px-6 py-3 text-left">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              CR
            </p>
          </th>
          <th class="px-6 py-3 text-left">
            <p
              class="font-medium text-gray-500 text-theme-xs dark:text-gray-400"
            >
              Value
            </p>
          </th>
        </tr>
      </thead>
      <tbody>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              TailGrids
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">UI Kit</p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-01.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$12,499</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              GrayGrids
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Templates
            </p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-03.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$5,498</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              Uideck
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Templates
            </p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-04.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$4,521</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              FormBold
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">SaaS</p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-05.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$13,843</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              NextAdmin
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-06.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$7,523</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              Form Builder
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">SaaS</p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-07.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$1,377</p>
          </td>
        </tr>
        <tr class="border-t border-gray-100 dark:border-gray-800">
          <td class="px-6 py-3.5">
            <p
              class="font-medium text-gray-800 text-theme-sm dark:text-white/90"
            >
              AyroUI
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">UI Kit</p>
          </td>
          <td class="px-6 py-3.5">
            <div class="w-5 h-5 overflow-hidden rounded-full">
              <img src="../../../images/country/country-08.svg" alt="country" />
            </div>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-gray-500 text-theme-sm dark:text-gray-400">
              Dashboard
            </p>
          </td>
          <td class="px-6 py-3.5">
            <p class="text-theme-sm text-success-600">$599,00</p>
          </td>
        </tr>
      </tbody>
    </table>
  </div>
</div>
<!-- ====== Table Two End -->
                </div>
              </div>
            </div>
