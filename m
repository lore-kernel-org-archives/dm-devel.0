Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798687010;
	b=V//uHbi4ARTjriH7SQlAiB+kz+G2wc3mWWzWHCg9iYQTs/5qQkEgCBcSZfOp/BWJMaJE
	 qDKgIWKOBXxc0Ster2pl2SaL/kqlLfo2AGjjMZBbz6s7GZP1oWDqXThVqC6A4fmNnfT+1
	 Yeon9M+sK2NmEM91HRX44MNde9a6j9dph8jgGmHDazasrX+Jfs4t4QtZpC7jr1P+hZBsn
	 EmzpDASFBhkWE4Jjkq8O9BVZUFk3Q1S2ID35gPprNmGWXmtrNDpWVqB9FK35j2dw21q0D
	 tBTRsYTFLOuZpu3GuTAtbG7KLOD3htXjGgxWBs4LcDnB4XockM8dbBYvc3yUi4Mu8qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798687010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
	b=LhL/zzirNqqaBUCR0N7ETM0rY66sMf5JaNXTaMPxCvwKqXerz3EBr0jqlb3ZvUcOEGgr
	 TAY1sfoWF6w/FC+NMDJ0OZSVulY7V1cDCuUwgdsyF1bAM5ny3H7p+ELweuwQxRtzvU1vW
	 Jueo7RIKsiQLTcUFxw0HrV5gOs6rQoBB/VyscYwA2j38QdVkshsJoAe99PNLm0h/ioY8b
	 P5MNJz+KfZ6yBnVxxBZBB3ar4WTru9bKgjViwK4gmAiaOMQ3ZK7DQrAJM9EnhDvkSb8+q
	 nIYuT+NgKheG1BozrNNewfLhtohZM9S++MVTWZucEDspPntZEqmwLZ2CZ9GTrMvPAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMNYsLqY;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B99606A683
	for <dm-devel@lists.linux.dev>; Thu, 31 Dec 2026 03:16:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12B99606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMNYsLqY
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-387486ad5abso14779102eec.0
        for <dm-devel@lists.linux.dev>; Wed, 30 Dec 2026 19:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798687009; x=1799291809; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
        b=LMNYsLqY2YoSUvIrSx1xgElHt1+gCaE8YLvbrU/pPGAULx8o59OAm4MuBWbLHhNZG3
         dHDzQAkqz7STiPm65s6e7dNLK1lpF1HymkJZWZ+BkF0v0n9RiX2XrC6d96QF081z+l7q
         +u5H6s6BoUhFQ/2+tXJopiFzmMxh1T/cn5R1hEXm/VmoImCDnb2mBprYQ36dOVJVANqg
         5OumnD5rEdpwvNYMMYZofnLNKcUUS0ZHczTdKuuQUrVlgcLPgvIt0BJ9tnT0CzjVs+ZA
         1o6cbBo6QbiwrM/d9j7G5umWn5h4jHZyFpEigCVwi3HF0CEnGprwJhMlt1mSQtYGtniH
         JBng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798687009; x=1799291809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4QfoKioy9nBn85Bfo8WC9tVJtAHeiPuwymT8bhKmXoI=;
        b=G/vkBYo2rayycEFWzTSyO4nRJSFpboWRBug7Y7HBOGeVB4/PA87rcSMIPKdhAP3ijA
         UVvMSZajIghN2uZWLg1PAnioYSybCBKTRpKw5qEYGr/Clzck7y+6exM6J53F+2oAnLKn
         0Ew4EZkV5IS80Bzxqzrk6IHJm+n6fXjMSFraIOcaPaqRcEAJxq+ZkmRyPjqjVSnKHO5m
         ugJy4KVwuoHMwcLz5o671Z2lLf3I1y3MccAFCW+l6xp44T2vIa0paNRcYukYgPiMzRTo
         E0xbOE8zV+ef/1HQ0mxHgKROVX3oHWQTgzmAkniU0LV5IUGKb2Gk3xGDSvmU4c4w7d2b
         wMQQ==
X-Forwarded-Encrypted: i=1; AL+hErEm8fldgfvkftyGnoMei3EDtIsyJMwGjSgzGabJ3nBRhQfSQYQrG4+auT+06449xqBB9Yflix/Cgw==@lists.linux.dev
X-Gm-Message-State: AB4q+uG6J5jpjZqU39cXacWAL8zb5vQyCE7bt+tdVhHIvSRoPvSCn53d
	vw6+2cphaUtEnCzOPHG09LHBH5koPvUC78uZBgq17Adqp3d6XLrQ9CH9
X-Gm-Gg: AZFdTZc/HKEQWBZnNCZOEE71v6CzPxGeo80619z4RW0xm1EWniag8FiwL8MI+wmiGSF
	DX11E1Q5Muh+fpV3+eWVnLqYMvwwGa/9hRTqREi7B2VAYtKXALbghiI+3HfgksJZNJ8Q/WwCfwu
	P266dCxCACeBpc6BaqQu/rHfwqnTOMduySIgE1GBrwdbMlQRC+CPglDdyVmpTE1FWD9hynFwi24
	U34vZ9eQ0OCd4HrnYjVaT8FgNJb79NqLX9ULiZHQF+8uZJJY89a8qvICmQ3fMwwbSW2iBGKnXoY
	5wjqzBdljG/HC+F1xAT0D/k8yAMgjVrK2/Txy1aGR7/Ov41nnTxq5Zt7UjIFR3PVKtWw5rRsseA
	+6xDS2GqrIZWsMwlOxBxczGPcytHTuoJyRbGiGa2hgcvUwk1fMkRK7PtOyofd0CdxsqUu16scrQ
	U5exDFHsEMBu8NPPpk2UGdo8/HJfB8mdb0vZJYHxbQDvOVfgSzgobPu56qiWkRghCoYMuFebB/y
	AlkGeMnE5W0yIKzL63Vu07NzfQQbz1gvN0ercVt3wLVY6fBbsCsf0uMIhK9oXhulG95DQ14rTdI
	A/rHswPhTnAIo64/twW2OnH2StPa8DIrpnsrBIuPbgK1e/jSIRHSWs8RH5a+gZFXgjOq8/jsUAz
	Rks+8EI2z7QDtLmTU
X-Received: by 2002:a05:7301:9f04:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38b180cde9amr41279575eec.1.1798687009023;
        Wed, 30 Dec 2026 19:16:49 -0800 (PST)
Received: from localhost.localdomain (144.34.141.108.16clouds.com. [144.34.141.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm49178384eec.18.2026.12.30.19.16.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:16:48 -0800 (PST)
From: Yuanye Ma <yuanye.ma20@gmail.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Subject: [PATCH] dm thin: zero-initialize pool metadata struct on creation
Date: Thu, 31 Dec 2026 11:16:40 +0800
Message-ID: <20261231031640.448702-1-yuanye.ma20@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The pool metadata struct is allocated with kmalloc_obj() and only part
of it is initialized before the pool metadata is formatted: the space
map root arrays (metadata_space_map_root / data_space_map_root) are
only partially filled by dm_sm_copy_root(), which copies the root of
the length reported by the space map. The full arrays are then copied
into the on-disk superblock by copy_sm_roots(), so the uninitialized
tail bytes end up written to the backing device.

Zero-initialize the whole struct so that the superblock written to the
device contains no uninitialized memory. This is observable by reading
the device back, e.g. a partition scan over the device branches on the
superblock content, as reported by KMSAN.

Reported-by: syzbot+edd08eeaddccb89712ee@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=edd08eeaddccb89712ee
Signed-off-by: Yuanye Ma <yuanye.ma20@gmail.com>
---
 drivers/md/dm-thin-metadata.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/md/dm-thin-metadata.c b/drivers/md/dm-thin-metadata.c
index 8fca13dcbe53..94f4081da654 100644
--- a/drivers/md/dm-thin-metadata.c
+++ b/drivers/md/dm-thin-metadata.c
@@ -961,7 +961,7 @@ struct dm_pool_metadata *dm_pool_metadata_open(struct block_device *bdev,
 	int r;
 	struct dm_pool_metadata *pmd;
 
-	pmd = kmalloc_obj(*pmd);
+	pmd = kzalloc_obj(*pmd);
 	if (!pmd) {
 		DMERR("could not allocate metadata struct");
 		return ERR_PTR(-ENOMEM);
-- 
2.98.0

