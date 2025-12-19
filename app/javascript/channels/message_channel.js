import consumer from "./consumer"

document.addEventListener("turbolinks:load", () => {

  const messageDiv = document.getElementById("messages")
  if(!messageDiv) return 
  const conversationId = messageDiv.dataset.conversationId

  const form = document.getElementById("messageform")
  if (!form) return
  form.addEventListener("ajax:success", () => {
    form.querySelector("textarea").value = ""
    form.querySelector("input[type='file']").value = ""
  })

  document.querySelectorAll(".chatimage").forEach(img => {
    img.addEventListener("click", () => {
      const modalImg = document.getElementById("modalimage")
      modalImg.src = img.dataset.image
      const modal = new bootstrap.Modal(document.getElementById("imagealert"))
      modal.show()
    })
  })

  consumer.subscriptions.create(

    { channel: "MessageChannel", 
      conversation_id: conversationId
    },

    {
      connected()
      {
        console.log("Connected message channel.")
      },

      disconnected()
      {
        console.log("Disconnect message channel.")
      },

      received(data) 
      {
        const currentUserId = document.getElementById("currentUserId").value
        const isMe = data.sender_id == currentUserId

        const wrapper = `
          <div class="d-flex mb-3 ${isMe ? "justify-content-end" : "justify-content-start"}">
            <div class="${isMe ? "bg-primary text-light" : "bg-white text-dark"}"style="padding:10px;border-radius:10px;max-width:80%">
              <small class="fw-bold">${isMe ? "You" : data.sender_name}</small><br>
              ${data.content || ""}
              ${data.image_url ? `<a><img src="${data.image_url}" style="max-width:200px"></a>` : ""}
            </div>
          </div>`

        messageDiv.insertAdjacentHTML("beforeend", wrapper)
        messageDiv.scrollTop = messageDiv.scrollHeight
        
      }
    }
  )
})
