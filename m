Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063229;
	b=dkhPDOBHkJMhYZh6pqGKcjr79ykfhgA1aPrJpzE/kersyBVdy5AIASX2RLi9BITRy81a
	 BJeaBk4Mz4/XpDPtNP/dnTnyP/jF9NBxHrIMaJRgbaej/ion/yVMoU8D/ujqPP03qmfsj
	 DZoVyF40Hm3vU7ChhjNdl8kZ+sdYtft7FBKEjRtHal29O3sJrb9//1/zGMsF+0m+crouz
	 FxCUBnZMMvNLMuCXVNyGN8HtUG4jRCCjdcKp/BcJhr/7lGX6BxKEeG68+eoyfbJ680co7
	 AyBGfVHlvmGprTUdxn6oCc4Bk1vecylrIjt+LKoExYxmKaOUTFkZqK1XIofw2sk0K9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
	b=aAKAiJcVg5uMiL+jQUEYRJzk/dwUED3BqfDG8OlYAI2D1MJGFocX4qeh0z2l4+1dEnXm
	 wdMK003FaRkre8s2bq2/fPQSsc4ogKzQKC7JCtJnffECaDi6qxXlhsiK7B0eNmrKMkkzG
	 kHgXqww3mnCINP+S35l3cWNS9xekKpX5CETK1lSyEU35EDRFrSvNXc4puHaoIg52sH+bX
	 5xqPx2tm5K3jKjggFULpCwM1omTzHeB6mHk+dQ9+FBFqGXMEJC1j4poSO6PLEKrbJNj3M
	 NxgfDPg9emF0k8FvTk7G/ymP6AD0RITJgupbqAO+C8584wnjZEAArMrYAesTkbVVaSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvz.org;
	spf=pass smtp.mailfrom=openvz.org;
	dkim=pass header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=bQ9S+SdH;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1D7606A32A
	for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 18:27:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B1D7606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvz.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvz.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvz.org header.i=@openvz.org header.a=rsa-sha256 header.s=google header.b=bQ9S+SdH
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dee593f18so10358274f8f.3
        for <dm-devel@lists.linux.dev>; Mon, 30 Nov 2026 10:27:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvz.org; s=google; t=1796063228; x=1796668028; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=bQ9S+SdH+omOhrgS/Wp+zOt8ByGJjkxbjwMgZ6LSMryWe52X3ojPJSD/BqMc+XrbBP
         U91gDp2sD7/ajcyY55oQNGg5LiQeDqjKtN6DtQ0twUZhBotF+h6dZchSn6088f/hiYHp
         X5Pf+ZkZAS0PkrqMmD8jgkGYoYIRadKgdjUnD2o95aYhtd4KH6J+8juooGCMoBdL1l2X
         Fr8i95c6I7Tj16CWVGqkcZL5v67zcLLsWMY0vRr6U0ylUQqARoP5Jfz1oySWSWOlAhQZ
         eHI39iEmd8xFO/XZpkCaKGpzO11likvMXkEFYNB6G/gTlgxTNRPwM/UtdMYn0sle0ges
         rOjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063228; x=1796668028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S4vKhDuhbgs0WvJv7mAigCY+pIuY/3BFhoSVxHcgnMs=;
        b=dnsgVdPhYMYWftZLpCXYfQGy/IWRuEgx6HJwZO2qCUyGEvQIHjIN98Te0nGg1FfRGs
         uifT2ePuzojeShuuhEaHSZzunSqTYo5MlMMMiL4QHDvfghdJ1vSXU1M0cAIfCjamH6Kh
         3unbiuMtatx7eDv80UGF5GFQBL5Xxv4pvPEqE++oVhuTEs7O142xygQD3BFjEtr+i1Pj
         NMgL4zXw9ryxj2BQ/MHAkuZm05wMUvW2LuSgR7qPWKiqcEuxPbJGnUhgTT/poMdHtyux
         OAYNCF6n7vitJ974amaAu8fB5Toe04SSHHJOBn5V+gxOEhd4XzfjHPf/vOu5nParg8AS
         OXHg==
X-Forwarded-Encrypted: i=1; AL+hErEb897k/afKQ2gmCMjDj3HNErcgl8poKjA6rvNX6GTC6uev+LzCqHNSYIfJNm/bAk+f1RutTvPM4w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8AcZ3j338ymZHqVGMlN9wXKWN8Kbi6xwY/ntB8ijDt1ibtvEgz
	BH++rFlluFmetqP1L7UW5xrhH4CMKKoLNBd+KY60CYUCugKxTpRDHSp/klzWPcvxHgA=
X-Gm-Gg: AZFdTZcDgr3FscW/048xg5NvTcs302mnpwvidRIpNaAAqYNvWF3KpbGqUEoDImq3Yag
	o4pgjx9ioLLlU2JZpr4lUEnbKYQRheySYilKiLmCwfdjpH/CDsb1uxVas0QLxNDzggE/DOfrhYO
	aOm56Pt9dj9Pywuc5iHFsb0TBPfP5iXrK+to/+vBode0LirLuVHcmUpDBUpBZRHUXtFWDd68LI9
	PWoZEiINQ3b9fvtkmHA+Qxekqtk0nKapVrd85bUj0EHbM3rAGiCM/MXp6w0t3qqGHHtjHHgTsli
	C9XAdj0W1/koWmoxjjpWnuLeVr651BvzToxqnYVIdusP39y0VxPqISj+46F750JQgo6C423/Z36
	csk2a0/3gF3JTSp8JT8U2W2/QEMecVnPRkCbTGQyGVLj3jsxcM0ct9IV7/gkC0uBtJHobjsAIHA
	k+q2d9RV4TPV1lozop+Z83COT11YHvNhatV1Pz/00yBAKSBWbdsT7lJQD+faS8x4x6LMJG2DAAR
	xZumsIHouV/FJMmFBeszm6+/CCz6KdOnhwC/u19F53CBSaX8iXRrRws887sjp2cg/Cx9tAXx8x6
	ECQEHQ5sNK22gxgriCxAfNhACYM=
X-Received: by 2002:a5d:65c8:0:b0:492:ac00:b3b7 with SMTP id ffacd0b85a97d-4abb2ecfbabmr54153575f8f.27.1796063227702;
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
Received: from artemis.sw.ru ([2a06:5b06:b600:300:5748:a9a4:9c41:84f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb41f4sm63908482f8f.7.2026.11.30.10.27.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:27:07 -0800 (PST)
From: "Denis V. Lunev" <den@openvz.org>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	dm-devel@lists.linux.dev
Cc: bmarzins@redhat.com,
	thornber@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	den@openvz.org
Subject: [PATCH v3 1/3] dm persistent data: put back the reference a failed shadow dropped
Date: Mon, 30 Nov 2026 19:27:01 +0100
Message-ID: <20261130182704.2728591-2-den@openvz.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130182704.2728591-1-den@openvz.org>
References: <20261130182704.2728591-1-den@openvz.org>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Denis V. Lunev <den@openvz.org>

__shadow_block() drops the original block's reference before it reads
the block, and every error return after that leaves the caller pointing
at a block the space map has given away. The block allocated for the
copy is lost on those same paths.

metadata_ll_commit() shows what the dropped reference costs. It stores
the new block in ll->bitmap_root only when the shadow succeeds, so a
failed read leaves the space map's index root at a block whose count
has already reached zero. Every commit after that shadows the same
block, fails to decrement it, and fails:

  device-mapper: space map common: unable to decrement block
  device-mapper: era: metadata_commit: pre commit failed

The metadata never recovers. dm-era reports "era Error" and fails the
writes it was tracking, which takes the workload's filesystem
read-only. A read of a metadata block can fail for a transient reason,
and one failure is enough to get here.

Take the reference back where the shadow fails and release the copy's
block, the way dm_tm_new_block() above already does.

The decrement of the original stays where it was. Moving it past the
copy would hold the copy's write lock across dm_sm_dec_block(), which
starts by shadowing a bitmap block of its own and so takes two more
locks, and the targets size their dm-bufio reserve for the peak
without them: commit 490ae017f54e ("dm thin metadata:
THIN_MAX_CONCURRENT_LOCKS should be 6") set thin's budget to exactly
what rebalance3() reaches today.

Fixes: 3241b1d3e0aa ("dm: add persistent data library")
Cc: stable@vger.kernel.org
Signed-off-by: Denis V. Lunev <den@openvz.org>
---
 drivers/md/persistent-data/dm-transaction-manager.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/md/persistent-data/dm-transaction-manager.c b/drivers/md/persistent-data/dm-transaction-manager.c
index 7401add01d12..90d0a95d940c 100644
--- a/drivers/md/persistent-data/dm-transaction-manager.c
+++ b/drivers/md/persistent-data/dm-transaction-manager.c
@@ -299,11 +299,11 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 
 	r = dm_sm_dec_block(tm->sm, orig);
 	if (r < 0)
-		return r;
+		goto out_free_new;
 
 	r = dm_bm_read_lock(tm->bm, orig, v, &orig_block);
 	if (r < 0)
-		return r;
+		goto out_inc_orig;
 
 	/*
 	 * It would be tempting to use dm_bm_unlock_move here, but some
@@ -315,13 +315,20 @@ static int __shadow_block(struct dm_transaction_manager *tm, dm_block_t orig,
 	r = dm_bm_write_lock_zero(tm->bm, new, v, result);
 	if (r) {
 		dm_bm_unlock(orig_block);
-		return r;
+		goto out_inc_orig;
 	}
 
 	memcpy(dm_block_data(*result), dm_block_data(orig_block),
 	       dm_bm_block_size(tm->bm));
 
 	dm_bm_unlock(orig_block);
+	return 0;
+
+out_inc_orig:
+	/* The caller goes on using orig when the shadow fails. */
+	dm_sm_inc_block(tm->sm, orig);
+out_free_new:
+	dm_sm_dec_block(tm->sm, new);
 	return r;
 }
 
-- 
2.55.0

