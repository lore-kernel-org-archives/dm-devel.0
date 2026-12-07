Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677564;
	b=zPPXZltGVYYOuEAVo6be8YyNfxCoaJ6ZIfvXgPvUW1Te+Rs1w3g7DRaoUCVYe/I81CRy
	 z5pZvEYB5yQwDPzssPS4YrQdd/3WSgWC8GDNPrMmDw7tDqpFx9wUeVDJjhVJ6ART6HUbm
	 d2pXQskkS4KaTelPzjlFBjxX1wQKjgcHz0gGFsqgA6RQsTy+Je8djc0M6zexhPlb1xXNC
	 oX5bq0lwUpW9qF8SrkvSLSBbScptwKui2b+DFfLDASZ2ywVyUWgqMexPQQ6u8rk6ZdKuj
	 hcF4CtvpVxMF1O2tjzSrQOHGPWCVFXVUp5z2Uq0K8PjsHZLEIm3vRPp0920NTGoyzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=2XnQhGzm8iIGr+BPa9NlSk25r5qXqHWoKuoW0ZEliiM=;
	b=2gvutGZ+dHuA28lGrErvitgmL4bN4VEAp1oJXbVImmyEKBFBff+s10NOlxlk/Gpe2UyO
	 SFshYx1Kv4wzu9mwg2NvzoRd477UWfZdML631ZlKKlcbfy9mDkatI+TeFlSBeiWIBT2+m
	 JobG3Hs+2oDGXsBniRlFrhgadq+Lr/O0zUdwiC6zJzmWy9dx7sh9q3Vbwa2i3PNZapacQ
	 lEHxEJLoKYe+r94u9rlWRb+sChbV/ZoWxEa6DEsUtWC6a1UFOAEPQ6wlNcHhsmAewCDb3
	 sOSLQSR5otXy8DuokzZVuRZF1z5y9Z8kGtKA1ompE9p4OmvwcdPIXmKWIoJ/rCqIFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d57uR5qS;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910F1606A31C
	for <dm-devel@lists.linux.dev>; Mon,  7 Dec 2026 21:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910F1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=d57uR5qS
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so3176117f8f.0
        for <dm-devel@lists.linux.dev>; Mon, 07 Dec 2026 13:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796677562; x=1797282362; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2XnQhGzm8iIGr+BPa9NlSk25r5qXqHWoKuoW0ZEliiM=;
        b=d57uR5qSFjE5EOVWdfo0pm07nn4i7E7aziMW7+XKsarlG1ZuNQtGHkCcKH5s/YrOXQ
         zdX80FuVlwCTcFwSCpRIlXUBWXKKY/eOzWimYN1JC8Rv+p/S/7GNqfArG2ezBwySlOYJ
         SN4QpHwbNycgFVWEvIMNU3f0g3aBNnQrLndNCO9168uLUK1SXpzb9gKFweUiPoD1yi1+
         ueQuCb14VM9Gc+LuoXCqcsqDSNEN8M2GLG6kyHz1VfWMI0ks4idTAVMoHthtjmev5KVp
         wciM0MTm9Myh7DzvGOZWOjiBW1ws+kqsEE2Wz5wJfONRx9o6wMcD3L8hyVj1EW/mlX5S
         kE/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677562; x=1797282362;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2XnQhGzm8iIGr+BPa9NlSk25r5qXqHWoKuoW0ZEliiM=;
        b=BprmTEQFWGzg4wXTISU0ch5Xl/kCv2d76FNf2R7sWvmLjN/RTuEThNL/VATSYHLr9T
         bdhS0gxZFv3I8gG64fwc1aJyy2n7yMXUARC8Fz/54eFnQ1KNFDqt3slQg5iKmVf9F99d
         x/2+IiLjHR+JtknBrWeCim63qdnxnzvEDH60oyBZ3KlItDt5Nc4/y4j2O4YKCt8r1hdi
         UTnqDn6A87z9NdQZvo4ME6y0+RqymMRyolne/GwMr45a490QqwBNT8zsxE3CZWTeJWd2
         DcM1EXra2HVsJW5i0715YuQ/2krDm1xsQ4lpWqL701vo1+VqppApB06Les7eO/+1vio6
         Pmiw==
X-Forwarded-Encrypted: i=1; AL+hErGEUjTl2ZpDumfl3BU8dCiNl4/W1FadRg5uM386NozKNs58YbW3Rot+MKEKagEtsbwR3tHEtv1oxw==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGzefA9q2SAmEuqqTFSXFzFeNxL7x8/HJGjsDY5w57L0Fl/FKW
	Z4p22bBPisZpDM47T70NDCNkQ1hjhzqOeD9PEx0R8Rsiu6SL5jMERmcVDxvfYnTWtW4=
X-Gm-Gg: AZFdTZeasJvCAkv54EI5I46g45fxZ/r3BJKLX12/bPADuYG3Px2EamxvK/Oyq4DACc6
	BXXVX9rb1rO3du38x8C64hmIK0v0Ufll29e7k8w6yiOcCye3ESYKwZ4yQcgz3ePIZTtcrYIee9S
	vyhpA7z4apuTa/lQETW7SbWv/aEc2N3Nq/XDwFEPDNXE6uI3ChyMVVL0OkFNPoJi9a0OACQ/piB
	q/W/+ulQQSj2KrfF22YvyWz5Mwjoy1uf5wGyUG9KCZvbkpJ5sU/7sv/Z9UYPo1yznr50Dw15ASY
	br1IwEn438sGocvMThumyeM90jgsRv1IXS705dsqVNm2JV1gXAttpmuw/6mG8z2O0jLx2L8jESk
	2Y+ss4YJ8rY7nEJgI2bXcv0Z/Xul/oakg34sO9muA00zm0y64+8dM34/sLjyvrtNRzojHQd3ri8
	wSiFm86HJH/vvhGXJY8m7IZQ7kwDn3yI0QVIz6IdIp5BB+GWMwgPhAprI++mC2MVba0hKUsKtQU
	X4t7GVjtg9iT3HiZZ/dyEvs53KAomjeQeZ9RHLviy0IQbP0ZOyRVJ/E5Wko8VBjMIwc9V9iXEcD
	s5+klnRlbmzx9Lkg60T+8U8xnWy5h/QxjrkfRyvDYfSnAZAZ9r4WR0x/ID7llhilkVHNAPjKep9
	mSgzc/0wS/RWFu0Yrkg8=
X-Received: by 2002:a5d:5d89:0:b0:4a8:1b63:215d with SMTP id ffacd0b85a97d-4d1e974e022mr25282407f8f.27.1796677561753;
        Mon, 07 Dec 2026 13:06:01 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d17340187dsm26605891f8f.27.2026.12.07.13.06.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:06:01 -0800 (PST)
From: Martin Wilck <martin.wilck@suse.com>
X-Google-Original-From: Martin Wilck <mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/4] multipath-tools: hwtable updates and
 multipath.conf.5 fix
To: Xose Vazquez Perez <xose.vazquez@gmail.com>
Cc: Martin Wilck <mwilck@suse.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 DM_DEVEL-ML <dm-devel@lists.linux.dev>
In-Reply-To: <20261206180616.14231-1-xose.vazquez@gmail.com>
References: <20261206180616.14231-1-xose.vazquez@gmail.com>
Date: Mon, 07 Dec 2026 22:05:57 +0100
Message-Id: <179667755764.287323.7256137074970273803.b4-review@b4>
X-Mailer: b4 0.16.0

On Sun, 06 Dec 2026 19:06:06 +0100, Xose Vazquez Perez <xose.vazquez@gmail.com> wrote:
> multipath-tools: hwtable updates and multipath.conf.5 fix
> 
> Xose Vazquez Perez (4):
>   multipath-tools: hwtable: add IET/TGT Linux SCSI Targets
>   multipath-tools: hwtable: add IBM/DCS9550 and fix comments
>   multipath-tools: hwtable: add and reorganize DDN EF Series (Dot Hill)
>   multipath-tools: multipath.conf.5: fix path_grouping_policy description
> 
> [...]

Reviewed-by: Martin Wilck <mwilck@suse.com>

-- 
Martin Wilck <mwilck@suse.com>
