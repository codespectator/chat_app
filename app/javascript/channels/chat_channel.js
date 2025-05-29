import consumer from "channels/consumer"

consumer.subscriptions.create("ChatChannel", {
  received(data) {
    const chatBox = document.getElementById("messages")
    const chatForm = document.getElementById("new_message")
    var html = `
      <li class="relative flex gap-x-4">
        <span class="inline-flex size-8 items-center justify-center rounded-full bg-gray-500">
          <span class="text-sm font-medium text-white">${data.initial}</span>
        </span>
        <div class="flex-auto rounded-md p-3 ring-1 ring-inset ring-gray-200">
          <div class="flex justify-between gap-x-4">
            <div class="py-0.5 text-xs/5 text-gray-500"><span class="font-medium text-gray-900">${data.email}</span> commented</div>
            <span class="flex-none py-0.5 text-xs/5 text-gray-500">Just now</span>
          </div>
          <p class="text-sm/6 text-gray-500">${data.content}</p>
        </div>
      </li>
    `
    chatBox.insertAdjacentHTML("beforeend", html)
    chatForm.reset()
  }
});
