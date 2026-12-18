Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634645;
	b=fM3GJKSKoW3GxoPoTQcHtEYKt+cJ29/hWTs7Qj1iNHr93naw14BRq1e40B3OP1YCXuNE
	 /ARdObTRo92lsD4wjWwCGgJz+OGL4ZIjkSuE2BC2/VnIX3ssUNkw/dhgsd6qZLsteaZaF
	 vAIboW1Cavz8RFEAakhDNbSN+DG7H0xntjpnbPKi7Q2JbDe0knJBw+CFvxWJhsQH56NK/
	 D1BOsjMZ3s4P4EAPkhexJUC5pwYx2CvnfVO9ZsqFIoIJ9yz79Uze+YFancUnrh+mQQmVs
	 7Vzi3wKnkk48tBYM+Qm4HbqRohVKIQEDEQCF0en83aWwox6gDiNgH9vBAHDgjl1syTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=61t3r1+xqC9kcsm5N+wEyVi7qljO1LWjyKCDMQJcwG0=;
	b=YcfkNyd3AzaAMWHfRrjO7BfTwBodMnPjaa+1MDVKni2GXqcFXQMzEHZ/w08oWSvjdLAw
	 zD8QYLXwYO7s3Ont5wEOC//Qb1H+4E0pg4Bg8BysRKXi370aiM561bwgwgV/FsHO4zJQ6
	 Z/0PcmuDGY11KM7BzTfWaZ5j6olkXGykb0N6ZnluL/4YImAPR6zbqg8IT4qa1IIXqApKg
	 LR+LaH/B/rWr4BLZJx8Oew2pOZiFfvQ7p+HDR2E27eKbThAb8AtlA6MRhJav30n5EEqpr
	 +VYzq6/IBxCN0OKhhRAT8y0Tuz8YefDZMT1OgV9Fqwx/PmLuG63ZfociB1n2lVddwGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BPNaaD3A;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460F1606A32D
	for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 22:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460F1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=BPNaaD3A
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso870629f8f.1
        for <dm-devel@lists.linux.dev>; Fri, 18 Dec 2026 14:57:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797634644; x=1798239444; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=61t3r1+xqC9kcsm5N+wEyVi7qljO1LWjyKCDMQJcwG0=;
        b=BPNaaD3Ask0kn73B/KGErlQqZV3WPEl/cObMgkKSocxQvBbp4DnKgHVIZkufBM5wZz
         3fFoyOqVwtOVqC6ARHNG6fPKtgceUm29XfSyfvzq0h0T73JRiP28mdHl9bDz1ekw8hN2
         EAQWYCnotmvNvp5IaRCXrzauGZqwTDrTqIpZevH47oKJeEwj61a4tbO20q0lGLruel0S
         PWvGMOS34SltdOkktN9t47ofWDqrwK7bmPUQDk11QH92wc/9/ZtVwQKTFimBmTH7/qkr
         udCC7exs3q1EQmGh+lT1JC7lJ2nigYTffqI3tEmqa+k906FdtANzNabakdQzL+wZZQEW
         NxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634644; x=1798239444;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=61t3r1+xqC9kcsm5N+wEyVi7qljO1LWjyKCDMQJcwG0=;
        b=FT508Ar/EVKIbqlvQjbJnIbZg5Ig+HK63H35c17yjbVVdSnTH50r94aHyPbr5DkUM7
         mMwOFBPo4Tm9RE429usS4KXTfUN+HmHh9tE1h3GLkhBl6k2V3TmjgJGpVq1jniHr3xFd
         KlXhqTPJVe1LtP8z5OxW20pUzQk3jCvYnI5JeE0l0Fc+VV8JOhWu1j3gTk5vzJ6y2XZ2
         xHqs4LKl35vioiFhGUMZ7u2ios1tF3Zmd5HIckJvPhf50dRunDnecuv++nwp23X3PYJ6
         ZgteDBgXAOkfThCRchvbAbi7C3OTJykvwceyVWkQI2iEXpGFdepW5h/amOSkmbDzo607
         743w==
X-Gm-Message-State: AB4q+uEK2/xCsGJTOb1IMRhqKqCdEpD9mZ2dwKnKOq8b6TEGyup1VHTV
	x8kChZr6TM210XgE23aN+Jfka6Y7bSgZxAQqZ+uO54SaeNbGlYEEowtrCUj1kxRmOweKyiRc9wJ
	Cf3rOOGE=
X-Gm-Gg: AZFdTZdqC9TJOZPKUO+Z/GE0KLGpG60eRfNhWnILu0pyd6XIFRRqFErVRarHDLUfXOj
	Mh1eaIU2KTZ/Gz/KbxirBzSY1HBXsgjHfvCIEJtAawqpZ7vaJNyh7FJn28rDeq97fKkJ19/yUA2
	yTczZkScChSVNY8/JsfXHQPJ7ouLeV/oCjb1vMrr5N9TpHJme6pJ1XD9tWZZ/3xcgQ0gW8+EiZP
	qzWyTtkyiBs8smjyNMGiAZ2Vbne3bDGO7ZrFxF3nNQn9vwz2YKSC/3ZOKCqJJBODrlL1PKqpyKB
	jkZaP1WatW+9Sp6GD5UhPfuxiYgi7N8SSVTXfs5y7Z++/BCIBPbz/JOGUCwKis8rRcmAXAW403l
	gAIEuS7t8KXmCZdss2M/dlnUfZXwDhcZFdjVPuzD9R3bmYVzQc0lr2DWHaqp8v9zD3P0DPJqXjq
	AZz12mRPcVylmm/YOJ/3nc6efV/IOLpHcK4AY78RtEUmc7l2aZj9DMihqdhBeWyjedWEkdkTJKK
	EZfFx/K74EVqi7GhyUMh1vhRYIe2xoyeqBU4I3T1Lbc3H6eeH9zb0M0o0C9jKRamRpId1E0qGhi
	k0K0Fqa6Exwj6SXjslSYkUpWFbMhr1Ebp2u/HGvR9AkPUgK/kleb8OeghXS+FWI/R8ecq5swYqg
	wNhHeEAurFi7/frUonuThvkwhCN0dpZgiroR4fg==
X-Received: by 2002:a05:6000:1ccf:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4ee522165d2mr2144541f8f.9.1797634643629;
        Fri, 18 Dec 2026 14:57:23 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4eb7a0f44a1sm16900146f8f.16.2026.12.18.14.57.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 14:57:23 -0800 (PST)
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
Subject: Re: [PATCH v8 0/1] multipathd: recheck WWIDs of re-added paths
 with the device
To: Brian Bunker <brian@purestorage.com>
Cc: dm-devel@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
 Martin Wilck <mwilck@suse.com>, 
 Christophe Varoqui <christophe.varoqui@opensvc.com>
In-Reply-To: <20261217194952.61909-1-brian@purestorage.com>
References: <20261217194952.61909-1-brian@purestorage.com>
Date: Fri, 18 Dec 2026 23:57:20 +0100
Message-Id: <179763464029.476443.247400074493147409.b4-review@b4>
X-Mailer: b4 0.17-dev

On Thu, 17 Dec 2026 11:49:51 -0800, Brian Bunker <brian@purestorage.com> wrote:
> multipathd: recheck WWIDs of re-added paths with the device
> 
> During an array controller failover on an iSCSI host, multipathd
> briefly put a path to one LUN into the map of another LUN, and I/O
> meant for the first LUN landed on the second. See the v1 cover letter
> for the full sequence.
> 
> [...]

Reviewed-by: Martin Wilck <mwilck@suse.com>

-- 
Martin Wilck <mwilck@suse.com>
