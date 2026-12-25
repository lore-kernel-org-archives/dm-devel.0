Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220840;
	b=ChP9FDig/btcSZ2UgKrNqnWZnFOOWCA1dg+fvv+KI562QaMKx8Umtn+ibRCjdJCHLRhg
	 TPQmk90dx10sSIZ3ueH9B2Y1EPsOJwvkocXudR8p/BimOKWhkC4fhSKSDFel7LJxpC87e
	 x+wdQLpcBoSMc1VllesflCpdQXktg/NIIJVgPNRtp2wqIcn5UZve78GDFJawkcKza4DcJ
	 NCLb0M5/HprYA62ZfH0ktIb/hGoHKMXsBzwI0JxSxG8kOvXjCC/UvQNzqok0whSjX5A7h
	 IzPdfS2aAvblSl5b+O0eIkYeI2U5i3OERymN0x018Br9zEkfG9fUCcnpfVl/hzzUzFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
	b=MtePTynRwQkIgVgYuRoxEWH/vuKFXqh7TKNrAMLUl/3ibu2uNfiNrOJ0Ke0JUXQ0FhFT
	 I67rxKdyqj9UJFwuFRKQGhAJKO9KDNAItvJLcuyjzE2TLejeksYXKG8G8bOA59nBDX0A2
	 BqXXNvb0B1PjssM9PPOIKPeqlhBwZINPy+dNmb49/Bm8tKfMY2s0yZh8MzASS5uhZ0zgh
	 Ffb6AryIcEPA0eQ+zUu+7dzQb0iYVs3AaxSFETD+bav1BEP3sWgIrJZwJn/z2SVGW5Iim
	 UH86O09aNkpDTXJMsdg8n7OkTAIR+Yn/S7zXxU9jHFUDfkf25WYiU4Sgb0Sgfl3vFWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="Ftq02/Mz";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B103E606A326
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B103E606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=Ftq02/Mz
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so19315945e9.1
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220838; x=1798825638; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=Ftq02/MzeoayjXarxloFJ+dZU58WqYp/+nYD+fEUBNloVlJzaZutTXMBKRQ2ZiFSmH
         dBLU+EDc+IbK4kB0eM1FdTG0EpHktrrpfP5s6OtfupH1RhEzNUoMGdW75BfuZISJKKEb
         60nUfmhUF4TDxctkm9OK5giuRw1ZyoSWL3ZOc8TeSlbv+XAB9YTc88QCYjOt8cvgweZJ
         DyA5CgCm60M4jx3M3xbmvZ2m/3Xblq66TNubBUHV5486+bxbwYFzcM7/DTHtrF1rb1zd
         DfQx8SKUNprW6OE09OMxOStB62yZ88hJqe9XPBRgEm6oIcnlCT0jGzeO5ouUfP6/2qVx
         DoiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220838; x=1798825638;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YbirxwYO+Q/5LzyE32Q8ESdqH3t6w3BAdZ6PV/kM3IA=;
        b=hPjgi7gJqewrweadBOYDpRPUSYM7WBjw+lOL8YU7w/AObBHcuXwoOkW+yb/EKJfLSM
         HMCHqb0/SzLM9Ttp4Uv8ubOI9+0sDGbsOYSlVIW/m88cOlkZLDykKQrTnKjTvzxZxEIe
         yiTScpoEGOKQfz3KrDZWV7a0Wfvqd1jvTaaW6nSblH2u3qUztHvTCBx8bJmarta6MFAT
         27oQtC22aqOWugOumc0GcsYFpZLGofyPrWIXGmWIkI2E4aQXQU1BnYvipEtrZ7QPcqWY
         I0gOHqyYVkNWPnc+mJYpq5nbuxJanhlqu1Q81CZhN8nIoW9cv1o9gz9iedivo9iOb6c/
         omkQ==
X-Forwarded-Encrypted: i=1; AL+hErEFnNGgFvqWUDp/yfrRpHdF9xH7qkkEamHE7n2KMpXmVpDHWy/0v19C2FIqwk0qHSL81eKL7U9aFQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFfZVjEcv2ZtYwhkwz5NAi6QcwhtRouOhO4SiX7p78fBBVNSKja
	pHBJdRZzsgR8B8iwXnv48SzN8Xig8WL9axpTHTPrO7LmuLOytPAejNwCofAQ9URsLf4=
X-Gm-Gg: AZFdTZdWdcrK1NtSqQzTY3+rkU7vJHrixp8g0gu+O8AG10PpfDP5xMqlllgR+63Cph0
	MI5ZTuS+dP3cTzXjC/E4MjkrXETOr7R11TrvNXTlC6m9+biAIKkct9nzrRoP+QDvemGeFozn8PC
	sDhrQrJlf06yClanIqifnC6DjWWQh7hYxXEH1heyc0mB8fLScrMjAFLz4Yg8zBGjuZoiw3kri8q
	o92f3ed37TrfVBnT2U66ysIBasl6EbVfN9lmLDbNP6vr4smQ25Wih/nbYPfj59Mdb/ambo7A3Z6
	tt0QQ0VL50ygjdBU9piBHTD1uTJMcSWqbwRRjddGvFTAdGnrmUO1l6sp8STzD1Q70ad3rtLxuBu
	ic+ckpdWf7dF0nbtbGzqKeOB2TJBbPMj8kKDRxHFVG7Pighk+QnhpMj3c4ViODx3tau1FrPhiMl
	7J2PYynMO1K+KGe8GOEdeB0tCe+53WnFAiarI4Pu/tiChEXdYNcRCniRc+Ji0nueyPJLSPND2wh
	VeyH7KT9r97qrk5u/zvf+EnOS6U/mz5jmScLzd4R+dJf6aALrBgYjvuk3PGCnX4wzykjfBpuXep
	7cV0e51U01q0whPbTTyZxtGY68Xa30Uj+0m8yQfCTnlBUNHO7xgnhA8UHQJzKo9Nz3lPfHabC90
	jwEp8kXNFsavuHV38WM+7LQ==
X-Received: by 2002:a05:600c:474c:b0:4bd:9564:39cc with SMTP id 5b1f17b1804b1-4bdcf8b197emr191816265e9.20.1798220838170;
        Fri, 25 Dec 2026 09:47:18 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm455484485e9.15.2026.12.25.09.47.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:17 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:16 +0100
From: Lars Ellenberg <lars.ellenberg@linbit.com>
To: Jens Axboe <axboe@kernel.dk>, Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
Subject: [RFC PATCH 6/9] dm btree: add dm_btree_find_next_absent()
Message-ID: <c4f304160af5abde15e15b9fa3d76340da8c0e57.1798220518.git.lars.ellenberg@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	linux-block@vger.kernel.org, dm-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	Stefan Hajnoczi <stefanha@redhat.com>,
	Eric Blake <eblake@redhat.com>, Christoph Hellwig <hch@lst.de>,
	Ming Lei <tom.leiming@gmail.com>,
	Ville Baillie <ville@vmb-tech.com>
References: <cover.1798220518.git.lars.ellenberg@linbit.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798220518.git.lars.ellenberg@linbit.com>

dm-thin needs the first unmapped block at or after a given block to
answer SEEK_HOLE. With dm_btree_lookup_next() that takes one lookup per
mapped block, so a long mapped range costs one btree descent per block.

Add dm_btree_find_next_absent(). It descends to the leaf that holds the
start key and walks the run of consecutive keys from there, leaf by leaf.
An internal node's key is at most the lowest key of its child, so the
walk continues into the next child only if the run reaches that key. The
caller passes an end key, so it can bound the time it holds its lock.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/persistent-data/dm-btree.c | 70 +++++++++++++++++++++++++++
 drivers/md/persistent-data/dm-btree.h |  7 +++
 2 files changed, 77 insertions(+)

diff --git a/drivers/md/persistent-data/dm-btree.c b/drivers/md/persistent-data/dm-btree.c
index abfbbab8c7c6..e160707f4d26 100644
--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -498,6 +498,76 @@ int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 }
 EXPORT_SYMBOL_GPL(dm_btree_lookup_next);
 
+static int find_next_absent_single(struct dm_btree_info *info, dm_block_t root,
+				   uint64_t key, uint64_t end, uint64_t *rkey)
+{
+	struct dm_block *node;
+	struct btree_node *n;
+	uint32_t nr_entries;
+	int r, i;
+
+	r = bn_read_lock(info, root, &node);
+	if (r)
+		return r;
+
+	n = dm_block_data(node);
+	nr_entries = le32_to_cpu(n->header.nr_entries);
+	i = lower_bound(n, key);
+
+	if (le32_to_cpu(n->header.flags) & INTERNAL_NODE) {
+		/* keys[i] is at most the lowest key in child i */
+		for (i = max(i, 0); i < nr_entries; i++) {
+			r = find_next_absent_single(info, value64(n, i), key,
+						    end, &key);
+			if (r || key >= end || i + 1 == nr_entries ||
+			    key < le64_to_cpu(n->keys[i + 1]))
+				break;
+		}
+	} else if (i >= 0 && le64_to_cpu(n->keys[i]) == key) {
+		while (i + 1 < nr_entries &&
+		       le64_to_cpu(n->keys[i + 1]) == key + 1) {
+			i++;
+			key++;
+		}
+		key++;
+	}
+
+	*rkey = key;
+	dm_tm_unlock(info->tm, node);
+	return r;
+}
+
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey)
+{
+	unsigned int level;
+	int r = 0;
+	__le64 internal_value_le;
+	struct ro_spine spine;
+
+	init_ro_spine(&spine, info);
+	for (level = 0; level < info->levels - 1u; level++) {
+		r = btree_lookup_raw(&spine, root, keys[level],
+				     lower_bound, rkey,
+				     &internal_value_le, sizeof(uint64_t));
+		if (r == -ENODATA || (!r && *rkey != keys[level])) {
+			*rkey = keys[info->levels - 1];
+			r = 0;
+			goto out;
+		}
+		if (r)
+			goto out;
+
+		root = le64_to_cpu(internal_value_le);
+	}
+
+	r = find_next_absent_single(info, root, keys[level], end, rkey);
+out:
+	exit_ro_spine(&spine);
+	return r;
+}
+EXPORT_SYMBOL_GPL(dm_btree_find_next_absent);
+
 /*----------------------------------------------------------------*/
 
 /*
diff --git a/drivers/md/persistent-data/dm-btree.h b/drivers/md/persistent-data/dm-btree.h
index 1b92acd7823d..fe487edb194b 100644
--- a/drivers/md/persistent-data/dm-btree.h
+++ b/drivers/md/persistent-data/dm-btree.h
@@ -117,6 +117,13 @@ int dm_btree_lookup(struct dm_btree_info *info, dm_block_t root,
 int dm_btree_lookup_next(struct dm_btree_info *info, dm_block_t root,
 			 uint64_t *keys, uint64_t *rkey, void *value_le);
 
+/*
+ * Finds the first bottom level key >= the given one that is not in the
+ * btree.  Stops at @end, so *rkey may be @end even if that key is present.
+ */
+int dm_btree_find_next_absent(struct dm_btree_info *info, dm_block_t root,
+			      uint64_t *keys, uint64_t end, uint64_t *rkey);
+
 /*
  * Insertion (or overwrite an existing value).  O(ln(n))
  */
-- 
2.53.0

