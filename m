Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455272;
	b=HPWejxV9q8r8YVTABGXMBXHaICVhjHdZ/mSuUOxitmhn6Nfg5am1uMfXnWf8g8FCAA0M
	 t9wkrhUlv1ql7V+T+JC9I95DDvVF7Q8t7q6SeKSYexBrzw3kbLfFu+zJWLh8QXr3/c8of
	 +MRjB0bMccWhGxSp9o1KOcf/XS2eJYTgCoBaPTxVLAQINQM/nbvNClBYp4TGQz8neK1bH
	 6zpZDegzcpE4Pnl4UVgTdvR6MtMvfS4IyPDvqj7r21zLVO3TJLfPDi9Gvpu3XK7/qq+jE
	 wU+akNsstvumUN4gBukdMHP4eh+83oMeWSj5KKIzEHjR6qz3SdUP+xcPqmLETcqRnlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=lWCVsmy/95AO+h68IxR5HACon8WxxfEnf2unJxJPWuI=;
	b=fzrnwuWTXNnm4ZbrfgawT1PECY35Enx3In9vsw9yzchaNOg+qvkVtdC2WLtwSznu3s87
	 o2bWDJ352dvonoBZZwy7JYSx/m8Wfa9mFN6DLAFvLhcum+coRMpccC/hRULhcTTEbtEHa
	 UzFMX45ZvRhe1XMrISmZvQN1zSblDkRrq8bWx6QFlbPz24saVXbNF2f5vH5w7kP03Nk3/
	 O+LD/Nqluq4eB0dkjYje5VR8lP7AVvXLstZ0Bw20k4roGhd6eGzm3l/ZGqJZvWTqsD3Ia
	 Plr9R6MN+Z/L07IDI9MZU6JFvsASXYEnEIcxAGkO2KHCnin2XzWQLBUkSaZ2QM/Ob0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgBgUAsb;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EE7606A682
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 10:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EE7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UgBgUAsb
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4fcfea5f2so4140325ad.0
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 02:54:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455272; x=1799060072; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lWCVsmy/95AO+h68IxR5HACon8WxxfEnf2unJxJPWuI=;
        b=UgBgUAsbyz1u3oQCfe+7uy/ZYbQ23D3XvkE5beX0VYPlHqUBeyIYcjD2/G9VAY76Yk
         TQwVC4Xv/Ljzftdn8W7F3ttPl8D6MyTiKU2h9Jv5mr84AMjV1zQyCFas+rtnKMPCM4yH
         BodiIrhhnYNPwpTUOmtNofT32hii/1lqaESjYlqsRTj71rsuuREx19YfPeqsBHvu+Zu8
         DdDKk7UaLiVso3oSn4kSiWRPeCVb5v5y1UbxvAS2xtXphM+RbKcxf4mhZXfcIvmJnSGk
         DiLsrbKvJ1NAoMXMlFU9G5PE/aU+FMtr/52OIlKxDRSynTMxpaZg/8UsMYi0J2Z1ySr2
         9vVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455272; x=1799060072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lWCVsmy/95AO+h68IxR5HACon8WxxfEnf2unJxJPWuI=;
        b=SK5nXvroRTsleBojc0wHHXMBmU5D5bWyLfS5Co1nlja2zbSzJg16+8bQ23fLwmyoL2
         ZBOTOo/Ou4FhOoMTuOOPGipk0JAYBK57s1xmNFn+34G1P9Dm4wIFFULAmSKMbGv4mqpN
         vU/LUKee5jckjq7Tbr9H1ajIUyjOIww6dVHOt2n6+uFrtdCBLsFJy+N82OPCxXhva27Q
         VHgObh7J1zKrijGNKmhP0Nrm5W+LQdbHVO25zZJObBIe0AdM3ElgMba2h97t33A4D9FT
         U5TuQMbelq6vemY3RN2nfvDOU93VzA7uKUI9XKpUTY3ZgXciuxEOJLFOpFDBgJENi1Tx
         LL5w==
X-Gm-Message-State: AB4q+uGL2gK7WikskvIa3HSzunz3xNgROje1klHWTcnSLvOfjCicEcFM
	/ECBgk3XlUbbuvPMuLUWXk7AfKFahwoDfsEsMxN6jbujP4U32HHaL4iw
X-Gm-Gg: AZFdTZc407GHFQpF2IpxjzJyWGa7WYIwE+J0ggsye9DJfs40SQiFinrZaQcYDywrjeJ
	JB9+6JKZ+bp+YvHPmZ9wElpbE5xbBAEEvDQb7Mdr4DoPLG28FmmyayNNoW1qqQnv8fVS3swjgBL
	gobskAhAZ0sC65DlvWVjo95odp7NcuWvQ4MCLiZ/zTmaJMzvSDQywtDY58rMrOtvCQYqBHtmy2F
	gcH9kc/kbeyRGGPYlxWFIib5DGv/XkhDeIkwg9fRBwD+7wiDg/v2HoN2616bu7aKvsd5X/2yNx5
	zVxPwTfwpGkQLNvnwDhFFPSzalCPZO4zLUTa64jCtN7HJgHIm4hswYbZ4RJMfkHW/XqH4E1smXy
	ITOPIGfitdyaFdALJHDarW5OZiLHVkqfVKZvYD5zjZ3h8Ykz6ooTKaizTBS7/IpVNOPyNoPau98
	eC4eknm969GJJ1Ib8ocfafcSHtcioGGCQ0SsErQcCIjqA73BpoJuEiHI1Ia8lX9EPrUUR/Y2z92
	5v3ja9mmgH/y25aKLUvK7A1k5u1crOipLp1IDq3Hs2yudG3m2ONps6TpVVM3LH5o6tBO/MhvG/0
	g/IXNN9jOJzbP7lmQA4NyUpeeIHbiqw0VWH4900r05i63ejV3ZnAtBdOP1T6m7I2t91nXC3ljXc
	hYnHJrBgNgncSkE7MzOOLhQKLmMkNmuXDhT11u+slj9LHVHcPEDSkj64bcETm1ccwZY3CsbLcKU
	xNmFxAYzQnqeE=
X-Received: by 2002:a17:903:98f:b0:2f7:1d68:7984 with SMTP id d9443c01a7336-2f77211483bmr261993175ad.2.1798455271698;
        Mon, 28 Dec 2026 02:54:31 -0800 (PST)
Received: from localhost.localdomain ([2401:4900:8909:3238:4867:3377:b214:9540])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75509fb9bsm147238925ad.34.2026.12.28.02.54.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:54:31 -0800 (PST)
From: Naman Singh <namsingh419@gmail.com>
To: agk@redhat.com,
	snitzer@kernel.org,
	mpatocka@redhat.com,
	bmarzins@redhat.com
Cc: dm-devel@lists.linux.dev
Subject: [PATCH] dm dust: do not treat a flush as a write to block 0
Date: Mon, 28 Dec 2026 16:24:16 +0530
Message-ID: <20261228105416.45200-1-namsingh419@gmail.com>
X-Mailer: git-send-email 2.43.0.windows.1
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

dust_map() handles every bio that is not a read as a write to the block at
the start of the bio. An empty flush bio has no data and starts at sector
0, so for a target at the start of a device it counts as a write to block
0.

When read failures are enabled and block 0 is on the bad block list, a
flush thus removes it from the list, although nothing was written. With an
underlying device that has a volatile write cache:

  # dmsetup message dust1 0 addbadblock 0
  # dmsetup message dust1 0 enable

After an fsync() on /dev/mapper/dust1, the kernel log says:

  device-mapper: dust: block 0 removed from badblocklist by write

and reading block 0 works. If the block was added with a write fail
count, the flush fails with an I/O error and uses up one of the failures.

Pass bios without data to the underlying device before looking at the bad
block list.

The bug was found, and the fix written and tested, with the help of an AI
coding assistant (Claude Code).

Fixes: e4f3fabd6748 ("dm: add dust target")
Signed-off-by: Naman Singh <namsingh419@gmail.com>
---
 drivers/md/dm-dust.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/md/dm-dust.c b/drivers/md/dm-dust.c
index 954f4ec5a..0287af55a 100644
--- a/drivers/md/dm-dust.c
+++ b/drivers/md/dm-dust.c
@@ -229,6 +229,10 @@ static int dust_map(struct dm_target *ti, struct bio *bio)
 	bio_set_dev(bio, dd->dev->bdev);
 	bio->bi_iter.bi_sector = dd->start + dust_sector;
 
+	/* An empty flush does not access any block. */
+	if (!bio_sectors(bio))
+		return DM_MAPIO_REMAPPED;
+
 	if (bio_data_dir(bio) == READ)
 		r = dust_map_read(dd, dust_sector, dd->fail_read_on_bb);
 	else

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.43.0

