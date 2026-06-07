"""
Quy trình nghiên cứu: nạp nhiều nguồn vào một notebook rồi đặt loạt câu hỏi.

Hữu ích khi bạn muốn tổng hợp thông tin từ nhiều bài viết/tài liệu cùng lúc.

Yêu cầu: đã `notebooklm login`.

Chạy:
    python examples/03_research_workflow.py
"""
import asyncio
import os

try:
    from dotenv import load_dotenv

    load_dotenv()
except ImportError:
    pass

from notebooklm import NotebookLMClient

# Danh sách nguồn cần nạp — có thể là URL hoặc đường dẫn file cục bộ (.pdf, .txt...).
SOURCES = [
    "https://en.wikipedia.org/wiki/Retrieval-augmented_generation",
    "https://en.wikipedia.org/wiki/Vector_database",
    # "./tai_lieu_noi_bo.pdf",
]

QUESTIONS = [
    "RAG là gì và giải quyết vấn đề nào của LLM?",
    "Vector database đóng vai trò gì trong pipeline RAG?",
    "Liệt kê 3 lưu ý khi triển khai RAG cho sản phẩm thực tế.",
]


async def add_source(client: NotebookLMClient, notebook_id: str, src: str) -> None:
    if src.startswith("http://") or src.startswith("https://"):
        await client.sources.add_url(notebook_id, src, wait=True)
    else:
        await client.sources.add_file(notebook_id, src, wait=True)
    print(f"  + Đã thêm: {src}")


async def main() -> None:
    async with NotebookLMClient.from_storage() as client:
        notebook_id = os.getenv("NOTEBOOKLM_NOTEBOOK_ID")
        if not notebook_id:
            nb = await client.notebooks.create("Research workflow - notebooklm-py")
            notebook_id = nb.id
        print(f"Notebook: {notebook_id}")

        print("Đang nạp các nguồn...")
        for src in SOURCES:
            await add_source(client, notebook_id, src)

        print("\nĐang đặt câu hỏi:\n")
        for q in QUESTIONS:
            result = await client.chat.ask(notebook_id, q)
            print(f"❓ {q}")
            print(f"➡️  {result.answer}\n")


if __name__ == "__main__":
    asyncio.run(main())
