"""
Tạo và tải về các "artifact" của NotebookLM: Audio Overview (podcast) và Quiz.

Yêu cầu: đã `notebooklm login` và notebook có ít nhất 1 nguồn.

Chạy:
    python examples/02_generate_artifacts.py
"""
import asyncio
import os
from pathlib import Path

try:
    from dotenv import load_dotenv

    load_dotenv()
except ImportError:
    pass

from notebooklm import NotebookLMClient

OUTPUT_DIR = Path(os.getenv("OUTPUT_DIR", "./output"))


async def ensure_notebook(client: NotebookLMClient) -> str:
    """Lấy notebook từ .env hoặc tạo mới kèm một nguồn để demo."""
    notebook_id = os.getenv("NOTEBOOKLM_NOTEBOOK_ID")
    if notebook_id:
        return notebook_id

    nb = await client.notebooks.create("Artifacts demo - notebooklm-py")
    await client.sources.add_url(
        nb.id,
        "https://en.wikipedia.org/wiki/Podcast",
        wait=True,
    )
    return nb.id


async def main() -> None:
    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)

    async with NotebookLMClient.from_storage() as client:
        notebook_id = await ensure_notebook(client)
        print(f"Notebook: {notebook_id}")

        # --- Audio Overview (podcast) ---
        print("Đang tạo audio overview (có thể mất vài phút)...")
        status = await client.artifacts.generate_audio(
            notebook_id,
            instructions="Phong cách trò chuyện gần gũi, súc tích.",
        )
        await client.artifacts.wait_for_completion(notebook_id, status.task_id)
        audio_path = OUTPUT_DIR / "podcast.mp3"
        await client.artifacts.download_audio(notebook_id, str(audio_path))
        print(f"✅ Đã lưu audio: {audio_path}")

        # --- Quiz ---
        print("Đang tạo quiz...")
        status = await client.artifacts.generate_quiz(notebook_id)
        await client.artifacts.wait_for_completion(notebook_id, status.task_id)
        quiz_path = OUTPUT_DIR / "quiz.json"
        await client.artifacts.download_quiz(
            notebook_id,
            str(quiz_path),
            output_format="json",
        )
        print(f"✅ Đã lưu quiz: {quiz_path}")


if __name__ == "__main__":
    asyncio.run(main())
