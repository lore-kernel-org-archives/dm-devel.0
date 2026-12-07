Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611325;
	b=39RaF5glW+/P1KAM+8jlP/bGZXhIB3MgcGLJIoMjeyG2N2t4FnZ//ND05iaqNKc0wDNN
	 KF8vWGs+MvLJ5Uucg5UHscc3QfhEMX1o/Og592DwoibhD5BAKtnJDHywD9M5seC0PrG4e
	 v9gHZivXulM5tvEVv9/+mQFRi5cDQpxxiCwmy6u6mKfmMQB9OaJrk3M86YGsIoQRXpUKr
	 6CV1NeTfYhTc2+XwxGdq3z3ME1B//D15RgMDONKTZCbvo/YU90Yl99K9QTX+YUfxOF/en
	 18ztapNttXRrn2dJABZPO+Plq9o0Rz3X8e7nZKc8cp0vEn9imLID0AHFCIEBOXjg9Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611325;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=f4hzNSzeloSnbteVq1Q6MVah9H7yjfuadz/ckZPO+0c=;
	b=hzS4vtzMTFohIsW6MqUcn69TmZ3ZeUntYx54mHkltB8zPn91X73CPotalIlBSVq1Xap2
	 X8jNAlo5Zh7kWKnHjWLs+vuVLVftow5OQtVH0rTx6h9k35lVnxLsgqiHA6YVNm3QuEQUM
	 1J4TvBrJm+3H8XLCHp2vYJ32HE01M2OxQ3L5PUM2QB5Id5r/xZTbfSKTct6uqnXPrt4ws
	 FoZzBbltmhklnc8Na0KneQ6F5rtMlFozSUk5NqHDMRUAp5nhvo/Asl7XFDR07hcQsAE9D
	 tLinyZgGakfvyXfGOuLXfX0n//vnzDlTmb3knoTpx9xSLGu8qPMsWCVPJDnnP4IB3Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jakejoyner.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DD4606A31F
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 02:42:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jakejoyner.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386d822a548so203831eec.0
        for <dm-devel@lists.linux.dev>; Sun, 06 Dec 2026 18:42:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611324; x=1797216124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f4hzNSzeloSnbteVq1Q6MVah9H7yjfuadz/ckZPO+0c=;
        b=0vGUDMhXwS0wXLgvbdxGvnVsP+Dz0RblrAdF4B84qtXWm/gF7tVHhG+0KxJe7e5abJ
         dKJvxwVEYV6rLE+DofJGpOBsaAKoUCRtn+1xCJPU979iONphJkjvw/2ajZHm2STYD9Bn
         ithVCoW3jcqdJk24EZzoJnvVee2xSmxxwlBZw/KcN5e6mVwUbJq1eSEJ12ABAJ6qgRfa
         RpCoKu3sF2oUR7YUes7OLsgq44+gcW7p8DW+7NqF4KZhqmqXLjX0sIe3dqlG8d0PnFRt
         JoJtjxtMLnGPPM0SYkDLoKo9w7JfwEmbpOoOJursXC6gQg1G1X3xlT3QQz+OdiZfHZw6
         pVoQ==
X-Forwarded-Encrypted: i=1; AL+hErEOYQrzMbQVb9q7R7mSNahMc8HgWvVWWRyhL1C1Tm4Jblv25vcqBFOpwH3+QoZwTG9toDmRe686+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z/LMDIeZNSTrRNhjGENVaCawflQGifTYXkPXOuDd+y6XgoeyD9D
	tQPSsTDRCOj3IH86YBbcrC20nhxU7OAUhICyqvwg10t6a2HWu03tSglC
X-Gm-Gg: AZFdTZdvGQpxXwhPYgfPb1jF5H8r1fj4XIyOJW4pqX3RACXMRn5D4xKjWVsgFl6+n69
	NkSPx5D8V/hXya1V1pl/+MXz8iMTpZPimM2OsPejBZftWi2lV+Y/ZnvhWwJ9aSdU4pirwoABtCz
	Dj5crwxgSpKADhQC1zzcG/cG+PjQ+tNoOzQXOLZSYZGpKmFL2RI5B4+KhNNyu2TfVFngUSsFuJ9
	zhZ6xy4h9I9cNh+yFFxbYnNVaDNDq1CSaezhCS4QlZhYNNWkpignU1stSjl2avZfwDhj/dbDP5R
	EyghLh4qM8KPriXcaiw4zMr3qg6nxnaem7gnOACjtQNt3sFTmUaAy8XSrbUYtk3j6ohjVWaRmRi
	AfmoT/owblu/+kA8c4oaITlilbAXxeU6bc4A4Z75ZaufKHi9FSkcg+NDbCocRBNReUEKN3f0zRv
	rf/6GjU97bHjxEcqcGaYZKlgyrSb5jGgs734OchwWt/TPF35IiuF4Z6qcZgPHrXJWdtukBoLrZB
	fBZ5r0Auxf9x31mErxXWBtnC8z3A3aLLYdPw+mI4zPaO6+HzinBXlPR0NNhl4TtYMbstMZ4dU+3
	clHCpui/i1LPp5qX59jJU54iimBF8P/zlCz4mjL0g/o2Cu8uk/HPW9eklQ==
X-Received: by 2002:a05:7301:d80f:20b0:386:c9b4:86e9 with SMTP id 5a478bee46e88-3876071a8dbmr10016286eec.2.1796611323943;
        Sun, 06 Dec 2026 18:42:03 -0800 (PST)
Received: from localhost ([47.156.153.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm40396369eec.3.2026.12.06.18.42.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:42:03 -0800 (PST)
From: Jake Joyner <jake@jakejoyner.com>
To: Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: Eric Biggers <ebiggers@kernel.org>,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jake Joyner <jake@jakejoyner.com>
Subject: [PATCH] dm-verity: simplify hash level size computation
Date: Sun,  6 Dec 2026 18:41:57 -0800
Message-ID: <20261207024157.75198-1-jake@jakejoyner.com>
X-Mailer: git-send-email 2.56.0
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

Use verity_position_at_level() to compute the number of hash blocks at
each level. It shifts in two steps that each stay below 64, so the
special case for a shift of 64 or more is not needed.

No functional change.

Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Jake Joyner <jake@jakejoyner.com>
---
On top of linux-dm for-next, which has 2ec86312a1c0 ("dm-verity: fix
shift-out-of-bounds and overflow in hash level sizes"). Tested there in
QEMU: the syzbot reproducer is clean, tables with 2^64 - 1 and
2^64 - 616 data blocks are rejected, a small table loads.

An AI assistant (Claude) applied Eric's suggested line, tested it and
drafted this description; I reviewed all of it.

 drivers/md/dm-verity-target.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/md/dm-verity-target.c b/drivers/md/dm-verity-target.c
index 1906e487b20a..123711c03bb8 100644
--- a/drivers/md/dm-verity-target.c
+++ b/drivers/md/dm-verity-target.c
@@ -1588,13 +1588,10 @@ static int verity_ctr(struct dm_target *ti, unsigned int argc, char **argv)
 	hash_position = v->hash_start;
 	for (i = v->levels - 1; i >= 0; i--) {
 		sector_t s;
-		unsigned int shift = (i + 1) * v->hash_per_block_bits;
 
 		v->hash_level_block[i] = hash_position;
-		if (shift >= 64)
-			s = 1;
-		else
-			s = ((v->data_blocks - 1) >> shift) + 1;
+		s = (verity_position_at_level(v, v->data_blocks - 1, i) >>
+		     v->hash_per_block_bits) + 1;
 		if (hash_position + s < hash_position) {
 			ti->error = "Hash device offset overflow";
 			r = -E2BIG;
-- 
2.56.0

