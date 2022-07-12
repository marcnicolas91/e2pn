# -*- coding: utf-8 -*-
"""Full-text search abstraction.

Current implementation for Elasticsearch
"""

from typing import List, Tuple, Any

import elasticsearch
from flask import current_app, flash


def add_to_index(index: str, model: Any) -> None:
    """Add entries to a full-text index.

    If the Elesticsearch server isn't configured,  the application continues
    to run without the search capability and without giving any errors.
    This is just as a matter of convenience during development.
    """
    if not current_app.elasticsearch:
        return
    payload = {}
    for field in model.__searchable__:
        payload[field] = getattr(model, field)
    current_app.elasticsearch.index(
        index=index,
        id=model.id,
        body=payload
    )


def remove_from_index(index: str, model: Any) -> None:
    """Remove entries from the index."""
    if not current_app.elasticsearch:
        return
    current_app.elasticsearch.delete(
        index=index,
        id=model.id
    )


def query_index(index: str, query: str, page: int, per_page: int) -> Tuple[List[str], int]:
    """Execute a search query.

    Takes the index name and a text to search for. Use multi_match, which can search
    across multiple fields. By passing a field name of *, tell Elasticsearch to look
    in all the fields, so basically search the entire index.
    This is useful to make this function generic, since different models can have
    different field names in the index.

    Returns two values:
        - the first is a list of id elements for the search results,
        - the second is the total number of results

    If the Elesticsearch server isn't configured,  the application continues
    to run without the search capability and without giving any errors.
    This is just as a matter of convenience during development.
    """
    if not current_app.elasticsearch:
        return [], 0
    try:
        search = current_app.elasticsearch.search(
            index=index,
            body={
                'query': {
                    'multi_match': {
                        'query': query,
                        'fields': ['*']
                    }
                },
                'from': (page - 1) * per_page,
                'size': per_page
            }
        )
        ids = [hit['_id'] for hit in search['hits']['hits']]
        return ids, search['hits']['total']['value']
    except elasticsearch.exceptions.ConnectionError:
        flash("Couldn't connect to ElasticSearch server")
        current_app.logger.info("Couldn't connect to ElasticSearch server")
        return [], 0
