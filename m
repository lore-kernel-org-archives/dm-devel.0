Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606828;
	b=eXjKO0LK2KAxV8TzrLOydZEcpuJvM6Ou5tCNAo9dWqDEnHT53QOA96AhjuqdCj0enHmv
	 P0HxMs+e/1zyZnRUQLmEvVzEsaFw+zik5ideZxOTp2Mg+PBS+L099l9CLGg7IGg4scq2g
	 9kCh/ZV9NUN46XGKJBrJBR3Zmj/rVAl9erWK7YqO63O+UN1AbtTFCCCGg/Q5wopbw6fpT
	 eZhb62ZXFdnDjAZnKa/P0yNGnQxeJs49Ecfg9g4NUFoUkDGxr2hWp65OATsBRGydnijO8
	 cx5hFp28FO8UoRLZe20yGk6TsC3r40MbWyEydVk2dknA0AmQHopx6xt9lu3Oo45JglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Patchwork-Bot:Content-Transfer-Encoding;
	bh=HWPZiwLNuxY7i6rMiyVAMh8IhvKvxG8kusXphs7KU9E=;
	b=5rotVPchTY3aDhiOn1ch5nYnbRCN3xE/tiAfPTW1Oe+LsxTVEh8dqNZR2Qgjy8g9AtVb
	 VzL3aKV7vuogzmb4FZ8mwxL26vOymWWcyvVxhYVKCSf6V3zWk9G5Pl4k3DhMhOh2lvRyT
	 l557I7qHoeA/dF6YcsiQNfI8R0rTzjUkVx6G5o59sLBdbOayD9pJLtmAy/dFsCx47GXMd
	 vwecD5S/fhVzwR2ig/Nh+DOyX8/DdV7zdUs8xK7wDxjk5wA/zblxMADniSKGvI4h0zeo8
	 bfGYqte3vU6KjM9xZhlFbbxi84uuKjS6/NsSLbqkjlqUrvpzDYVqkvRRCbAC34ij2MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2LJXYgp;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF35C607A921
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 15:13:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF35C607A921
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U2LJXYgp
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4eb6c46faf8so82574f8f.3
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 07:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606824; x=1798211624; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HWPZiwLNuxY7i6rMiyVAMh8IhvKvxG8kusXphs7KU9E=;
        b=U2LJXYgpaHTvDiJQxDl/zojpQrdiPTWgH5C9AXsgSb/K6ikSOebopErCHK5bWLNcLK
         OCXxbRUFG37eL7c8RUeVzC5KtNBhGI0xaxqTVpEg7L8pxuqqClSjzmnOKspXHssU9cGN
         t838HWazVHOCdVaapTbfw3nZAls1Jdc6TTWpB7rDDxsL8qRYFwyyZfPm76TV8CkV0MIM
         9ol3UtoLL7XsA3n6fZZJw7C6XF4rMA3wj2NiluO5A98shvrpYpQmTkYas8LvQu0Dl4oB
         46QpuoxTUakLAoihoZcKzGsmMraZJqwojINXBHgviHn4eC7At/8ni+4pDtvEf3GBZ7MA
         NVYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606824; x=1798211624;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWPZiwLNuxY7i6rMiyVAMh8IhvKvxG8kusXphs7KU9E=;
        b=c9mROuexmic2Z2tMuHaSYVd1LPrT3l6XzveZwaPmdJCEkSQYgNPPRXQVUfpdfcKJ4Z
         A/PxRhKxBURkkStiP7ItDN10toNOlDIe4pJ3N+06ni7PK9WqDMzb0O/zplHxhyxATqJy
         sCJA4+7DCfVZnwyV8ySStSWtijHEs8SaSnFTXOwwiWzyYnA0Ici8tasx9q4dAecA6CbJ
         SpwsO8LGnSYNW/wdbPLUd2omkGSpPyQyMfRPJ1gyCSaBKS0HCC9Ib5x3xK603oxo/mNi
         pSXO6Fq4OW675JU2u0+TWHbKvNGNeXi9LhotlmtYiJJQ0WUvufiq+QqiUoXWPOibTY8M
         L7zA==
X-Forwarded-Encrypted: i=1; AL+hErHewXFO3DDKaBrvg7Osw1Tzu9KyZE3FXZ6hKYY+AIc/OUaMgs9FfyvcUMteHNAjP+1R+oddbFDYlQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHUAAS8F66Tc4BbhNK8pRn8FQTteOjQmIiD5FLRUD2SAMY+1oz8
	aevALzbjjnE/iK3iBqZui6sWu1ngUejctLLsBpv4ErhFyC/yDscdIRk=
X-Gm-Gg: AZFdTZc56Xp690KV0nrO50yTqNuw0C+hzzCP7gFiDePEt4HKxwWDK1r/BfRBkONlnt8
	cjaO+pdZcBFJfaRG4bvAHlU5HlznwIQ7p2K6NGHM3CcKnZLO9v6+8UrUsZSkBuOjWKBo/VsU+jb
	rUDi7v+a1FpHFXg5u3hwHnf0PlOOtvfVqJkU3IWo5SJAK8yiV0LDwhSq9tZVEr0Ewyw5BIhStth
	Tu+7KzFG6JbZl5raN5H2bylDd9xGJ5CI8XL7a3p3X/3hnk/oTms+x0uhzLs752sIQG5TgGlOIW5
	xsk8j2c8t0NkBTjbwg/pF4Bn0/7jq0oxXwWpCQ1q+f93yug4ZIX2EGS29HB5z/Ox/uxEOsOR67I
	LTqujs95jxMDxJSntbqgq/bDl86ZeQwitsLb8jZ59urztPVt9C9UmE/nY6WrN9eI/BeRhu8IV0d
	rUo240a1cMI5fuWNWtBtkUYUhoIid/JU+1At0k+rfRsoAiq2T7B3IKklmHDKcObgAPxOeXSrnx2
	yvASRFeuQpDTo/6IpSD9+vO5NS5XBDfuZBsAF6wwCu4KTyAYQdH3k0+0F1fu3bnV8hY0k63HupU
	nwGRgoCqwkcoX1Cx1EszIoMX0WwxtT1z6+uAk/JpkflM9jWEYnkfRYmEFHf2UXSXf59BqhnWAdV
	1O4FV4m8COuccxs0=
X-Received: by 2002:a05:6000:4a17:b0:4eb:47b7:8f8c with SMTP id ffacd0b85a97d-4ec1e7ffbecmr9681130f8f.5.1797606823410;
        Fri, 18 Dec 2026 07:13:43 -0800 (PST)
Received: from localhost (25.red-80-39-155.dynamicip.rima-tde.net. [80.39.155.25])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327e6asm20949745f8f.35.2026.12.18.07.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:13:43 -0800 (PST)
From: Xose Vazquez Perez <xose.vazquez@gmail.com>
To: 
Cc: Xose Vazquez Perez <xose.vazquez@gmail.com>,
	Martin Wilck <mwilck@suse.com>,
	Benjamin Marzinski <bmarzins@redhat.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	DM_DEVEL-ML <dm-devel@lists.linux.dev>
Subject: [PATCH 0/5] multipath-tools: docs, hwtable and cleanup fixes
Date: Fri, 18 Dec 2026 16:13:28 +0100
Message-ID: <20261218151340.13534-1-xose.vazquez@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Patchwork-Bot: notify
Content-Transfer-Encoding: 8bit

Xose Vazquez Perez (5):
  multipath-tools: collapse double spaces after periods in man pages
  multipath-tools: remove duplicate header includes
  multipath-tools: multipath.conf.5.in: uppercase acronyms
  multipath-tools: hwtable: refine hardware entry comments
  multipath-tools: hwtable: add Lenovo DSx200

 libmpathcmd/mpath_cmd.c       |  1 -
 libmultipath/hwtable.c        | 17 +++++++++++++----
 multipath/multipath.conf.5.in | 34 +++++++++++++++++-----------------
 multipathd/multipathd.8.in    |  2 +-
 tests/runner.c                |  1 -
 5 files changed, 31 insertions(+), 24 deletions(-)

Cc: Martin Wilck <mwilck@suse.com>
Cc: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>
Cc: DM_DEVEL-ML <dm-devel@lists.linux.dev>
Signed-off-by: Xose Vazquez Perez <xose.vazquez@gmail.com>
-- 
2.56.1

