Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798220860;
	b=gLynjWEFAbZMdiZBMxTPZWeiP4CHXWVkYB+gQXxP1JkL3fJaa7t4rBqjerAn6HdH1tWZ
	 CEHUaSiMQkHNF26RccWN2vPlRPFcwn+MkXOw5G9JyNWSxX5BEvTzwQUv+D31+fW+Smddd
	 WQNHloVcfwbC0dPzH1baAde+Y1BV79cjX3yVLH4aAisXoRTHhQi6EAaFsikFc3D0AFe2G
	 /G3q6tBiGRBgacJjK/XtcbmCpB+nl0vjemStKlWS+6fwyuai/Zuax6Ovagzl/+Axt+jBu
	 SohWhJu+8Dcx1lCvAB/CoaWCwFE6kej6Zc3Pnyt619xBD89CpwDc4K4haDO++v69bTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798220860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
	b=WqQIMmS36IoChYLQQxcq/5JeArg4YYEIq3SGOf+KyVNH03DdY+Y0y7jyTrKhj7aXlDlK
	 PQoD9DG9fbcGsE996oSA4hSrl+1jGfzrr1Pxln1AFIB/YGrsRDZi8/9jmeRJHy6aVHUNh
	 dn3fGLN6td8jGO86JwygVj2QBHP6lz5fXh6++30dGmObLc4hY0rP3Yc6jyiuHYen7/wsY
	 u1Qi61yg0cQZ7DFFQq5kOlqsTzE9orYiTEtGCUtPFoUb4e4Oo70iSQ+D3GvoyLlnIJpQu
	 JVbLz6rg3nUNvNnyWYKzNu43w2RylVPyjMg73btkY++IO0KK7oBj638/+ROIGVzE/tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OBp39LdI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC38C606A322
	for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 17:47:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC38C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=OBp39LdI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so25717145e9.0
        for <dm-devel@lists.linux.dev>; Fri, 25 Dec 2026 09:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1798220858; x=1798825658; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=OBp39LdIlxj7fLrU/E0wKcxSaSxcSiYzIpL9Fuc0qCe93pc5yPe46edCWnfA48+moZ
         La2iuAwOBdIuU4YztPRje1/vUHcfwOQ2L7y9n+zsDNFMQlRjzhI720GBxPqM1hmtUkij
         raP5J7bnRX97vY0psuLuqIQ09J3Q0kEbfkpKQNkqR/ERRXxByDb+1OCwA6PwjYZabY5k
         rvSO+Og2WyXmxzC4Ncg14m7genRSbC0aN7AGwRs2pIGcQ62h6sidrHhWsX5icshDHZzZ
         qVtdycD7JPaAA6jj74WGje5YuBwoRJ7KEqrnPtHC0LbUVjSHDwyHH8ZtXSsK2e7HbuQ/
         sW3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798220858; x=1798825658;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rav/BJ2XJ7anxdFamjf5r0Jfs0BOjAJoB+HH3/Axtf4=;
        b=S3JGLskVU+x8hTZS+tcJqVmCYowxG8mcqLaUMwra+bH3Nl7KByY2yStbSHqHLxSUCe
         5fz95GbwAi79ZPz8yF2N8CV+9pa651jnhLfxprUM3boxIaNGqZWcHdkPYFMBe72xKEIZ
         iu+HnwfOUoIB+Ed6hn7J6sXRvlrp0GK9pgxP6GhrBGr8+vUkVaDWVIeBm9XcaucQWRXk
         Hc26o0wgfmWbX1arNF2wSgvA1AoQzem80Z4D2VNc2D4P553IEaTu7XdCU2VPFSc+a8Oy
         dhH2lyMdXCTNmDMjUtEtdF7WDXlnWy1wyhs80yqv92Wra8bJkhOpx9TFXTw/5prDd8Ka
         +f3Q==
X-Forwarded-Encrypted: i=1; AL+hErF2X731B/eZlNFC1MZun1sIUyQq+sjqUHrMjvsrvnTBWYNbGARv1Gh6K41Y3cDkCvPnRBU64Z7evg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG+3K1ueZ4DhHBXEJcxhAdHAGvXBRrSdKzl8vj9KYo2YQJgXSSK
	6kUTvKf73uqseqYv0100gmLCJ6KYvlNG/kclJCs5XogSpikNjb1h1sCpvDYKR9CYicg=
X-Gm-Gg: AZFdTZcqi/k2pakuUYpnveFU9EycESjW/T6Zie5GoSAMxxk8KKN0P2irMYkIUVFeHNS
	9ZIBSPfszGUFu5CXHgjKrs6xCRaUbLAM9Ws4UymuYmvtWNijU4jpAVEffITdvYX+uxfi3ylJVep
	3+vuCMmH4lawOlXYcKKMnycgYqPeqTrSk1achYGhkHYvfZLFMT7eqPfoDmS/qXgaYARha+SkJ8v
	q/bqgcyuX3BXyd2Zm5wltKWdzC1dn2eKUKrFloRoZeHC2mvRxdeV881nY3Jdd9VX3x4Uf3EUX11
	AHl4v9XCT6QCF/ZkgLjSIwBL/TqXsXX783tINM5IGMCHPHERA3fR08hWsEACc6QjxaertlDT2WG
	skphg98aI68npyzesRZBmKqExSV5R0XgzaJsMqRWVeidrX6PjKOI/c4aUVu17G7Jpc/reFuM6V9
	B32nJ2lxpWhdo16l5GyFebhDnhrKmLucMB1Kknjt5b0D0dzptQVXtk5ab3jeu6F95vgZIbgoBnf
	pgtOaaUPs5AT6Po80peB5VUwD2TSqrv2dMgYxQsKXSdwo8TfV/IsMJoE9D8LOGbZUNKVxJCdA+o
	CGGEg+JCClW/95xbb5L3TbxTPa+N/VBpybAenhVpTitYPJqpj1nfpaeqzwNdt1VWLHxwwBbUQil
	SZx81Q5O91HUic3LSbhomEg==
X-Received: by 2002:a05:600d:2:b0:4bd:c114:f2ba with SMTP id 5b1f17b1804b1-4bdcf85bcdbmr166100755e9.4.1798220858418;
        Fri, 25 Dec 2026 09:47:38 -0800 (PST)
Received: from grappa.linbit (62-99-137-214.static.upcbusiness.at. [62.99.137.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2bab3baesm80545145e9.9.2026.12.25.09.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:47:37 -0800 (PST)
Date: Fri, 25 Dec 2026 18:47:37 +0100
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
Subject: [RFC PATCH 9/9] loop: read the range past the end of the backing
 file as zeroes
Message-ID: <4aab309db8c529036f409e84efa754167e1c3662.1798220518.git.lars.ellenberg@linbit.com>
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

A read of a loop device at or past the end of its backing file fails
with an I/O error. That range exists when the backing file shrinks
after setup. Before v6.15 only direct I/O failed there; buffered mode
returned zeroes. Commit f2fed441c69b ("loop: stop using
vfs_iter_{read,write} for buffered I/O") moved buffered reads onto the
direct I/O completion path, and the error comes from commit
f9de14bc7e7a ("loop: handle short DIO reads"), which needed a way to
end a read that makes no progress.

Treat the range as if the backing file were sparse up to the device
size: a read that makes no progress at the end of the file completes
with zeroes. Real I/O errors from the backing file still propagate, and
the buffer is still zero-filled before completion, so stale memory
never reaches the reader (commit 306df0716aa2 ("loop: zero fill bio
instead of return -EIO for partial read")). Writes there already
succeed and extend the backing file.

SEEK_HOLE reports that range as a hole, and SEEK_DATA skips it. If the
file ends inside a sector, a read of that sector still fails.

Assisted-by: LLM
Signed-off-by: Lars Ellenberg <lars.ellenberg@linbit.com>
---
 drivers/block/loop.c | 33 ++++++++++++++++++---------------
 1 file changed, 18 insertions(+), 15 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index cf44d3a36c7f..52350caf1998 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -354,8 +354,10 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 
 /*
  * Short read or write - if we get some data, advance our request and retry it.
- * If we get no data, an oversized completion, or a non-sector-aligned
- * completion, end the request with EIO and zero any remaining read data.
+ * A read that gets no data is at the end of the backing file: the rest of the
+ * device reads as zeroes. End a write that makes no progress, an oversized
+ * completion, or a non-sector-aligned completion with EIO, and zero any
+ * remaining read data.
  *
  * Unaligned completions cannot be passed to blk_update_request(), which
  * advances rq->__sector in SECTOR_SIZE units. Backing files can legitimately
@@ -364,18 +366,21 @@ static int lo_req_flush(struct loop_device *lo, struct request *rq)
 static void lo_handle_short_io(struct request *rq)
 {
 	struct loop_cmd *cmd = blk_mq_rq_to_pdu(rq);
+	blk_status_t sts = BLK_STS_IOERR;
 
+	if (!cmd->ret && req_op(rq) == REQ_OP_READ)
+		sts = BLK_STS_OK;
 	if (!cmd->ret || !IS_ALIGNED(cmd->ret, SECTOR_SIZE))
-		goto fail;
+		goto end;
 	if (WARN_ON_ONCE(cmd->ret > blk_rq_bytes(rq)))
-		goto fail;
+		goto end;
 
 	blk_update_request(rq, BLK_STS_OK, cmd->ret);
 	cmd->ret = 0;
 	blk_mq_requeue_request(rq, true);
 	return;
 
-fail:
+end:
 	if (req_op(rq) == REQ_OP_READ) {
 		struct bio *bio = rq->bio;
 
@@ -384,7 +389,7 @@ static void lo_handle_short_io(struct request *rq)
 			bio = bio->bi_next;
 		}
 	}
-	blk_mq_end_request(rq, BLK_STS_IOERR);
+	blk_mq_end_request(rq, sts);
 }
 
 static void lo_complete_rq(struct request *rq)
@@ -1802,7 +1807,7 @@ static void lo_release(struct gendisk *disk)
 		__loop_clr_fd(lo);
 }
 
-/* Reads past the end of the backing file fail: report that range as data. */
+/* The range past the end of the backing file reads as zeroes: a hole. */
 static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 {
 	struct loop_device *lo = disk->private_data;
@@ -1820,19 +1825,17 @@ static loff_t lo_seek_hole_data(struct gendisk *disk, loff_t pos, int whence)
 
 	pos += offset;
 	ret = vfs_llseek(file, pos, whence);
+	size = i_size_read(file->f_mapping->host);
 	if (ret == -EINVAL || ret == -EOPNOTSUPP)	/* no hole support */
-		ret = whence == SEEK_DATA ? pos : LLONG_MAX;
+		ret = whence == SEEK_DATA ? pos : size;
 	else if (ret == -ENXIO)
-		ret = LLONG_MAX;
+		ret = whence == SEEK_DATA ? LLONG_MAX : pos;
 	else if (ret < 0)
 		return ret;
 
-	size = i_size_read(file->f_mapping->host);
-	if (whence == SEEK_DATA)
-		ret = max(min(ret, size), pos);
-	else if (ret >= size)
-		ret = LLONG_MAX;
-	return ret - offset;
+	if (whence == SEEK_DATA && ret >= size)
+		return LLONG_MAX;
+	return max(ret, pos) - offset;
 }
 
 static void lo_free_disk(struct gendisk *disk)
-- 
2.53.0

