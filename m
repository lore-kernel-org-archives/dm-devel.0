Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220847;
	b=KV0EydvHX/kV24CqWpW1NgVrVZ0q2h3tht1+BaprhGGP0tSy22GnOHA25MtfnI+4K4cJ
	 25+E9gEj6oSvT20F+13LGoniwgsLX+mNg8T+WTzRCe7Z5x6RsVp/Ce3HUID5t2pgRv8JW
	 +IqArAw1n8l1vUZapXjzGUWrTjzskPSimt+MAG/2zYlacA+cNKTnd+UtkzoYOMqUM4xcj
	 Xdj2ZKpuMOfgYEzPPFP5r7/z/esBl3TNj+jTKCUe1ErdabjsAAScRRhDoPfmISAv3KHe0
	 6ZW91cKWFX2xw8pvfoEAOUlywA8g/z3tYYF/KIouguOlOEwVaujg7SJ9aIMs1ea+7Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
	b=jnNZcCkWy97Xo2VJj0xBiIvuykpEOTmLyQscJfnUZRdPsPf05dl7gGj+c1/sIHCfhNu1
	 8CYk44ZBlRAju5AFsMKwsuNAMAutIwnXJayjYOFj0CG4fsj6VMLyXt5/igQdbFs2/kyL7
	 3Lfc1L3Azgg/7hmvWevxqqss0SG3jZ6ORndA/5ZJpWRAVnSMi6nX9iAr4b5d8WfRSg785
	 L9eflBuAoMikRgSkE72qs71CVAA1MI7dJEW/MZW4vuBeVWM8oGRCVJ5aW9nDolaF5OcOU
	 lj+rXaqAvmKy9Q48jo1MKLTwEKclnPzLJO6qgFwcAlfox9azzM6fzk+VYLe6r54P1jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=xd4UKNbF;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE66606A320
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE66606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=xd4UKNbF
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso2343308f8f.3
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220845; x=1798825645; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=xd4UKNbFyDVRyJ9grYfsUiprq/E6Pv2C+3wNY+/oABnpt56Xz6zAn8m7Pu73LjuWq0
         ZK5cdHPUsU2VU1OywSQolEkFdXYZPxVykb4AHCLKsfs4v/XxSvYO7lVAVNX445TbBnaY
         AU2GJJJI7nb2SVITUrRxoKXsRukyxp+vR4XtbZ0OssU6sls+NTf5VaWLmbDDU48CFJNh
         kaeOQSyPc65VnDJHf/vC220OB0MsKkj1zjT2YFB59SVwnZiWtIMMhvxra87CuTDrCiUZ
         rEieJBxpR2NiRJBeNspMA5v5ineQ1d4A0502b5v9f4nSDlqnKDzk1zaxD8FshsYZ6ynU
         iirw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220845; x=1798825645;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=eIpjAfXdlNd56YAr/TwQcdimi92oX0O/7nFFNcPqtyg=;
        b=VNsnqcIrshENEOzz6MwNjlWMID+2sbLXmEAwtCvbXr3HqG6cHfKIqWwtQ59rEBayEI
         OGQ+KtggZBbtVtkcqqzO+h2gN3aGhT3wyum7FqaFAS5Vi0LDvlQ3Ct419dDswO9raPAE
         vT3AERAnn+eGfbGozhiHmPsvwoNaTr0vpofGqFbf5qq5lLR8u6vUVH82HZsAqA+K+NAd
         ykQsWxqMw2AH0XdDKYydWbjRkWCwGgHDojb2vXpK8Z5RqUkUFhtx9O5ibkcg6YEQsf5R
         H+uE3oBiPc4LAqaIBCs5uILGGZDc6bclGo2nsdlZFORPvVGRpFuUSHBCVpY8XPCCcWqx
         hIog==
X-Forwarded-Encrypted: i=1; AL+hErFJYdLoNbg/5Dr+fcwq/DXt+cf7AgYBptUkz/FPZQlc6u3lRHoICEGR+rqDoXdVplPnN6u1Q0G7xw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFUk4OHbxBfj/DfbkopFWOBq2q3Irjm/0U9lnK7kqGNJIDNOM3u
	L6wirinshV8egZjmAkTwtotBBiAkeG1LJwQ/UErFShT2ccO9TImNqAnLVuLr6HrspNmw3wah+Oa
	JQ0awwfCeFOol
X-Gm-Gg: AZFdTZd7aqgjeQkSgC3llGRMym4718jO1HJcqlCNKNrHAx0NG/gPl8OcBQpWlSRBfT5
	dsV3wz+5rqAVCcEjc6980laU0P5kB4Y5t/V6h7LdagP4N7EAiuuSR/DSNEQYwM1T2/sx/1F5+Pa
	GSrAl89o4f12nvAZxztrZKt877GOgGX2C6IOGBBVZSELMxtKLmen42Ci0ttZCGBBjydLCEvC/el
	SQuTqJ6nJ+UXSmR8uLwpyCyd1montyfaexuGahXd7MlXugZ8N+0i6wOK09fBDdOMZYELR0H9LOs
	Ciapqbcnbdls+0RXAweacK2lMQNXfqSvdtZTGr46/HLVzxoTqSs336sOQg5sbJIHYzRUH3tTlPW
	3qGsQFeoMGBc9r6EUvTVUk/yiKEb9WjFZVLR8MtbrvycXXCOkTh4mhu3c/tVvVOKhIm48QLiSgy
	tKpzcMXQgZ37XzTi2tk6ZWN7SM51jalI7Iv2+2pSVrThU1SwlXXhtmeYH38znsjcZSQ5SS2k8fP
	BoSrIIYUobBzXHvo5d1ReAs4q4NGes12H9j4y93Au8ZeeEDZd8a/+QvhrXKdEJHvo6KW/T7WoCm
	DW3udK2vhvziAAkZcRiNauWu9NW3f1kvcqT9jAw7VRhPSMYtG6YZSrEmFWXiTA+vOdALb7e1Cn0
	MceUsFMMhnGM7cWWUUctiEQ==
X-Received: by 2002:a05:6000:2383:b0:4ef:d4dd:44a6 with SMTP id ffacd0b85a97d-4effbcc1efemr21459302f8f.30.1798220845234;
        Fri, 25 Dec 2026 09:47:25 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm17950711f8f.11.2026.12.25.09.47.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:24 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:23 +0100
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
Subject: [RFC PATCH 7/9] dm thin: report unmapped blocks with SEEK_DATA and
 SEEK_HOLE
Message-ID: <fee4b95b0082e3eba5b67545d0ac70c958bccec5.1798220518.git.lars.ellenberg@linbit.com>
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

A thin device reports all of its range as data, so tools that copy or
back up a thin device read and write every unprovisioned block.

Implement ->seek_hole_data() for the thin target: an unmapped block is a
hole, a mapped block is data. Holes are whole thin blocks. SEEK_DATA uses
the existing next-mapped-block lookup; SEEK_HOLE uses
dm_btree_find_next_absent() in windows of 64k blocks, so that the root
lock is dropped and fatal signals are seen during long mapped ranges.

With an external origin, an unmapped block below the origin size reads
from the origin, so the query is forwarded to the origin for that range.
A pool in fail mode returns -EIO.

dm-thin inserts a new mapping before it completes the write that
provisioned the block, so a completed write is never reported as a hole.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/md/dm-thin-metadata.c | 34 +++++++++++++
 drivers/md/dm-thin-metadata.h | 15 ++++++
 drivers/md/dm-thin.c          | 90 ++++++++++++++++++++++++++++++++++-
 3 files changed, 138 insertions(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..f97ad0446cad 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -1638,6 +1638,40 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 	return r;
 }
 
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	struct dm_thin_lookup_result lookup;
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = __find_next_mapped_block(td, begin, result, &lookup);
+	up_read(&pmd->root_lock);
+
+	return r;
+}
+
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result)
+{
+	int r = -EINVAL;
+	struct dm_pool_metadata *pmd = td->pmd;
+	dm_block_t keys[2] = { td->id, begin };
+
+	down_read(&pmd->root_lock);
+	if (!pmd->fail_io)
+		r = dm_btree_find_next_absent(&pmd->info, pmd->root, keys,
+					      end, result);
+	up_read(&pmd->root_lock);
+
+	if (!r)
+		*result = min(*result, end);
+	return r;
+}
+
 static int __insert(struct dm_thin_device *td, dm_block_t block,
 		    dm_block_t data_block)
 {
diff --git a/drivers/md/dm-thin-metadata.h b/drivers/md/dm-thin-metadata.h
index 2f64f48b5f19..f09d0fcb1719 100644
--- a/drivers/md/dm-thin-metadata.h
+++ b/drivers/md/dm-thin-metadata.h
@@ -156,6 +156,21 @@ int dm_thin_find_mapped_range(struct dm_thin_device *td,
 			      dm_block_t *thin_begin, dm_block_t *thin_end,
 			      dm_block_t *pool_begin, bool *maybe_shared);
 
+/*
+ * Find the first mapped block at or after @begin.  Returns -ENODATA if
+ * there is none.
+ */
+int dm_thin_find_next_mapped_block(struct dm_thin_device *td,
+				   dm_block_t begin, dm_block_t *result);
+
+/*
+ * Find the first unmapped block in [@begin, @end), or @end if every block
+ * in that range is mapped.
+ */
+int dm_thin_find_next_unmapped_block(struct dm_thin_device *td,
+				     dm_block_t begin, dm_block_t end,
+				     dm_block_t *result);
+
 /*
  * Obtain an unused block.
  */
diff --git a/drivers/md/dm-thin.c b/drivers/md/dm-thin.c
index e695fc356c4d..8c98f8f242ca 100644
--- a/drivers/md/dm-thin.c
+++ b/drivers/md/dm-thin.c
@@ -4468,6 +4468,93 @@ static void thin_status(struct dm_target *ti, status_type_t type,
 	DMEMIT("Error");
 }
 
+/* Unmapped blocks below origin_size read from the external origin. */
+static loff_t thin_origin_seek(struct thin_c *tc, loff_t pos, int whence)
+{
+	loff_t origin_end = (loff_t)tc->origin_size << SECTOR_SHIFT;
+	loff_t ret;
+
+	if (!tc->origin_dev || pos >= origin_end)
+		return whence == SEEK_DATA ? LLONG_MAX : pos;
+
+	ret = dm_bdev_seek_hole_data(tc->origin_dev->bdev, pos, whence);
+	if (ret < 0)
+		return ret;
+	if (whence == SEEK_DATA)
+		return ret < origin_end ? ret : LLONG_MAX;
+	return min(ret, origin_end);
+}
+
+/* Bounds the time that one metadata walk holds the root lock. */
+#define SEEK_WINDOW_BLOCKS (1 << 16)
+
+static int thin_next_unmapped(struct thin_c *tc, dm_block_t block,
+			      dm_block_t nr_blocks, dm_block_t *result)
+{
+	dm_block_t end;
+	int r;
+
+	do {
+		if (fatal_signal_pending(current))
+			return -EINTR;
+		end = min(nr_blocks, block + SEEK_WINDOW_BLOCKS);
+		r = dm_thin_find_next_unmapped_block(tc->td, block, end, result);
+		block = end;
+	} while (!r && *result == end && end < nr_blocks);
+
+	return r;
+}
+
+static loff_t thin_seek_hole_data(struct dm_target *ti, loff_t offset,
+				  int whence)
+{
+	struct thin_c *tc = ti->private;
+	uint32_t spb = tc->pool->sectors_per_block;
+	loff_t block_bytes = (loff_t)spb << SECTOR_SHIFT;
+	dm_block_t nr_blocks = div_u64(ti->len + spb - 1, spb);
+	dm_block_t block, next;
+	loff_t ret, mapped;
+	int r;
+
+	if (get_pool_mode(tc->pool) == PM_FAIL)
+		return -EIO;
+
+	/* Each pass looks at one unmapped range and the mapped block after it. */
+	for (;;) {
+		block = div_u64(offset >> SECTOR_SHIFT, spb);
+		if (whence == SEEK_HOLE) {
+			r = thin_next_unmapped(tc, block, nr_blocks, &block);
+			if (r)
+				goto fail;
+			if (block >= nr_blocks)
+				return LLONG_MAX;
+			offset = max_t(loff_t, offset, block * block_bytes);
+		}
+
+		r = dm_thin_find_next_mapped_block(tc->td, block, &next);
+		if (r == -ENODATA)
+			mapped = LLONG_MAX;
+		else if (r)
+			goto fail;
+		else
+			mapped = max_t(loff_t, offset, next * block_bytes);
+
+		ret = thin_origin_seek(tc, offset, whence);
+		if (ret < 0 || ret < mapped)
+			return ret;
+		if (whence == SEEK_DATA)
+			return mapped;
+
+		offset = mapped;
+		if (fatal_signal_pending(current))
+			return -EINTR;
+	}
+
+fail:
+	/* the metadata lookups return -EINVAL when the pool failed */
+	return r == -EINVAL ? -EIO : r;
+}
+
 static int thin_iterate_devices(struct dm_target *ti,
 				iterate_devices_callout_fn fn, void *data)
 {
@@ -4504,7 +4591,7 @@ static void thin_io_hints(struct dm_target *ti, struct queue_limits *limits)
 static struct target_type thin_target = {
 	.name = "thin",
 	.features = DM_TARGET_PASSES_CRYPTO,
-	.version = {1, 24, 0},
+	.version = {1, 25, 0},
 	.module	= THIS_MODULE,
 	.ctr = thin_ctr,
 	.dtr = thin_dtr,
@@ -4516,6 +4603,7 @@ static struct target_type thin_target = {
 	.status = thin_status,
 	.iterate_devices = thin_iterate_devices,
 	.io_hints = thin_io_hints,
+	.seek_hole_data = thin_seek_hole_data,
 };
 
 /*----------------------------------------------------------------*/
-- 
2.53.0

