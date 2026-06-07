"""
Quickstart: tạo notebook, thêm nguồn và hỏi đáp với NotebookLM.

Yêu cầu trước khi chạy:
    pip install -r requirements.txt
    playwright install chromium
    notebooklm login            # đăng nhập Google một lần

Chạy:
    python examples/01_quickstart.py
"""
import asyncio
import os

try:
    from dotenv import load_dotenv

    load_dotenv()
except ImportError:  # python-dotenv là tuỳ chọn
    pass

from notebooklm import NotebookLMClient


async def main() -> None:
    # from_storage() dùng lại phiên đã đăng nhập bằng `notebooklm login`.
    async with NotebookLMClient.from_storage() as client:
        notebook_id = os.getenv("NOTEBOOKLM_NOTEBOOK_ID")

        if notebook_id:
            print(f"Dùng notebook có sẵn: {notebook_id}")
        else:
            nb = await client.notebooks.create("Quickstart - notebooklm-py")
            notebook_id = nb.id
            print(f"Đã tạo notebook mới: {notebook_id}")

        # Thêm một nguồn (URL). wait=True để đợi NotebookLM xử lý xong nguồn.
        print("Đang thêm nguồn...")
        await client.sources.add_url(
            notebook_id,
            "https://en.wikipedia.org/wiki/Large_language_model",
            wait=True,
        )

        # Hỏi đáp dựa trên các nguồn trong notebook.
        print("Đang hỏi NotebookLM...")
        result = await client.chat.ask(
            notebook_id,
            "Tóm tắt các ý chính trong 5 gạch đầu dòng, bằng tiếng Việt.",
        )
        print("\n=== Trả lời ===")
        print(result.answer)


if __name__ == "__main__":
    asyncio.run(main())
