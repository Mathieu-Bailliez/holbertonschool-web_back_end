#!/usr/bin/env python3
"""Simple pagination helper that turns a page number into list indexes."""


def index_range(page: int, page_size: int) -> tuple[int, int]:
    """Return the start and end index of a page in a list."""
    start = (page - 1) * page_size
    end = start + page_size
    return (start, end)
