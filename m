Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150540;
	b=YzZRx0pha9PNqx6KnzbGFa1zFaB5KFvJxtVD0I3xS2IHCWLQV+4avzKAT7S3++pYYBQH
	 xBSw6onnL6r7kQxrK6In6nDGwKuhDpNHDQSBHL1eBZDziDjta0ZfA5cGUYz4RIxnX3NYN
	 i7tPEVZVgoTfd1zgrrT3zS7OH6MxUbH4LSar1/m/Vyx78oifunmVY/5wn1SIAninNh8zx
	 jWdsfXOEpllXpOWeUNDbNoRU2LpTrT5dCz804hP7wxLI0xDPYLe6ckLRtsxmHEWQho6QX
	 2nnMJb/66dDSL/71aPCFo4iCd2iEfKsvMrmH1TZYtRNpyUjMY1pVe7eViR/cnwKDYgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GbGIuL5p6bGfUlLT17C8EjQdpaWXpvXdKZsNmAjIZ5I=;
	b=AxAApEcGGsTOVCocc3oVmXIhkse6g8wTSD5KrqAR3Dq9Tjim/qKPoVNzSnSGGs3vSWLY
	 1f6WWUroW+S++K9TjMeVH5wPvhigV5zwLXPhb7Y1G466u8/Jp101hQSOhpPtSvnzFlCef
	 9Vlfalk+H2XcCTITH1wTssMR3mUyUBnKTXZh2y2F1hOtDKn4bBKLUfh9q3/KPiND3yV95
	 wfsR0780JqT8z8MlYWAkS39zn7bbO97LLE+0idy9c4aTXe8AJIQUYeGSkDsy9bmV3h+Px
	 ty1lrmMgs+cTb74b3/ubokLoGIx3tOxWg8UEjIzhyNM9BlUwvdudG3nK1w9pctx0Eqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=b0J+cBtQ;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1236A606A31A
	for <dm-devel@lists.linux.dev>; Tue,  1 Dec 2026 18:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1236A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=b0J+cBtQ
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so18578673c88.0
        for <dm-devel@lists.linux.dev>; Tue, 01 Dec 2026 10:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796150539; x=1796755339; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GbGIuL5p6bGfUlLT17C8EjQdpaWXpvXdKZsNmAjIZ5I=;
        b=b0J+cBtQhnPNFjjfyFgLKPMT3n1hwQkouIgYIZBPYzxcvIw/Z/slDUgoVsKQV246oU
         qiYr+BgYkNAfiAx8vVn8A69jYH5pskFej1n2gJ1B3KKRTFcTEqa6TAPilQpi+vEwk4NV
         /m3GpCP+8htk6hT8tyjKT11od2p4nHnECJ/sfcMiCbxhNOugfYHYy/7vqMBZOHw1SPPE
         06n86DU7yFnVNA+t4LCWFT+bV7rEPnLGbJYB7fkKT9ErjVd1QcTTKARHaJ/eev8wt1D7
         ZPqIEzN5A6Ih+n5++WL3TrNWGkgzSSRzqxiW3OYzRcVALncbO8N6tuq8gwFnyLVcdXQv
         CB5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150539; x=1796755339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GbGIuL5p6bGfUlLT17C8EjQdpaWXpvXdKZsNmAjIZ5I=;
        b=iAXHUTNk3zrTfNMSj84oCJlD/K5j1tBZawyPXFd1xJCTLpuQH/StjLf9cvoO6IiW/9
         cy5xDgAUrk0wLz4PENHlQW0KQt0UsDfuXH62RKAyQjwNGoziPRosooCLN8HaUcbgyRro
         M7KkcFA1WpqnpQ6kw7sTT7K0CQuj7NVK2pY6mwEH5vXvL0ab7fKmUzjJ93Kwv5mPrVY1
         Ymqikgnr6RH8e+l96DSTl5uZ+IE98MSq+fCpJm6Ef6F5gtcVmpyKeZGdQWdC2no0yCHY
         ESkV+UfhnXhmebkZum0H25IlcE7ytklA9mADYSNej+x2Sy0cArLjK+0qcE0M4Ea0/JHe
         zxUA==
X-Forwarded-Encrypted: i=1; AL+hErEzdHztwGB2lVVG1zfrytDI7jD52uNd9VZk5dpGT19ud0l3SttwOMiSCT39HBk59v8lD4vkFAk3Wg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+RPbbb33U4yF2dsiSSr+v8jVBfL0W815WF+Y+3rmq3dPWLd1RO
	dvJeAF9bB1xpaPkZc77P6BNN7SlLEKXvnE7Gp8RSCFxXOGwqSdybraH988aABa+5j5c=
X-Gm-Gg: AZFdTZej0kBVXIca+eXBhXOYkCzfk83wfXpYOwpzbkIaDxLuGBZIf2/qGMfqJqZbla8
	7J0gwgINhkbIf+w5fu179xd6SkBi1pq7w51riv1ahoKkCWEnjj3sNqJfzwq7rg62uzysnauCEPE
	PUStjBnza30TrACI/l1oDguVlku2ZUSU4BEjNclCiy3eu4z66WI1C/nP0Dx4+IHmcl3hsCPXpZC
	zCERIo2gEXaBY6NU3wo6coVByftqdGe+wUk/KZoGS3Zm0fUlBWuNlbq1r4Ha8F32VcmzR8m8k+L
	8l6Y9ZuNpiiDJMjzt2dU6hjJBPebQYtjRxH2C/FD6H3N2ZJGZXfy36sA9RxXP1tM/1nIexM3ajb
	wTfSuz7ZRCmA1P6MTFurreH4KsKsqJtUu7eAI7F7L4tBkrvOQaDZS0hQn4e/vMWFYkECge9rkWM
	Es+2xDYGoLyOxsLdnxhCU0bDCpih8VVSHzH694yUEd5j5fKraxfVj8PPIM6Wjw4xb4i336MeZWz
	O9XAREi3jEGnbP74ZAV2sHfCQL2XnAJLFW2XvB1LJVEkW3HFablTjNZsEbaIjH+ZN3lky2oUrVw
	+Vjlbmb9HHe74VqJAPB+I7NFHmO0QFAUQry95dLNydiKKXL5hwqRGw8mx9r9E7K2bRjAP11StfW
	ZCSl0EqSUaXvaWEUU5pRX+87UCR++xJWqlrwjtd5VJXLrOEQTRAU9D+s1YmxopgQICOSAcsCAlM
	Pni6Wgb5/KJdz4SbVq+A+S3hqbMAzTrRBtZnPN/NW6eRRygHQ=
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr35665141eec.1.1796150538744;
        Tue, 01 Dec 2026 10:42:18 -0800 (PST)
Received: from brian--MacBookPro18.purestorage.com ([170.85.204.103])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm123937996eec.21.2026.12.01.10.42.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 10:42:18 -0800 (PST)
From: Brian Bunker <brian@purestorage.com>
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Martin Wilck <mwilck@suse.com>,
	Christophe Varoqui <christophe.varoqui@opensvc.com>,
	dm-devel@lists.linux.dev
Subject: Re: [PATCH v5 1/1] multipathd: recheck WWIDs of re-added paths with the device
Date: Tue,  1 Dec 2026 10:41:11 -0800
Message-ID: <20261201184111.19059-1-brian@purestorage.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aw4hyKRMjnLFt6uo@redhat.com>
References: <20261130202558.28849-1-brian@purestorage.com> <20261130202558.28849-2-brian@purestorage.com> <aw4hyKRMjnLFt6uo@redhat.com>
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

On Mon, 2026-11-30, Benjamin Marzinski wrote:
> Since we're tracking the reinit_mode with a path_add_mode enum, it seems
> to me like needs_reinit is unnecessary. We could just default
> reinit_mode to PATH_ADD_NO_MAP, and either set it to PATH_ADD_MAP for a
> INIT_REQUESTED_UDEV path or PATH_ADD_REINIT for a changed wwid path.

It would work, but I'd rather keep needs_reinit. PATH_ADD_NO_MAP already
means "add the path but don't create the map" for the merged uevents.
Using it here to mean "don't add the path" would give the same value two
meanings in the same file.

If Martin prefers it, or if a respin is needed anyway, I'm happy to fold
it in.

Thanks for the review.

Brian
