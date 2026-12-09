Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850349;
	b=vd2Jp9LOP6totc1cMesKeiUl1dudw8ljiRApIRLfi00dJHiXlrAS+vBoIrZ0rFtjakRx
	 dV4wv8lh/17CtMADvKcrtyPnfSR6sbX+m076ulMuzVr7flahQ2rz4q9m0VK6yi1I/6ESS
	 9G+QpcTqxuYE0Kzs634yI6aVibwsriXQjIngiI3NcxVIJJG+c08f2FaagiAhqNLJIuNC7
	 xmqUaPDkTTrlPk3ezc+sL3Zxa9cPv9T9oL8rmdrpc4AJgNrvH7+MeOQPU60AXTd1T896z
	 Db/y6SlaVebMVwyVUauOGPice8kzo+2jhB7K6Va5iyh0J72h2xFRNNlhevfAq1mn++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:To:Cc:In-Reply-To:References:Date:
	 Message-Id:X-Mailer;
	bh=r22GRBj50jSZQmP1f3MmXGqUu2OGR7dTgHx3Pcgvf5A=;
	b=krE+WXfKj3HWqdiizckLggFrEwzqVUNojmdluTEHiMZTeoBBvLRIZcp3kK2WVBZBM8GL
	 77i+rzBHuifIX7BXzSkOD7qloPkJb3WifpnC+Cgr7Fqo2XDP/jiz5806uR1D3OySTjJag
	 yJwxAjW/Y+NsQgVMdS50ttxixUwlNpg+IsFx9LZs+rIgGizjzmN0feNiwKqM2JrJEwj1B
	 ylnhJjuQb2ORdW1QGi+EkUAS3ygh35nbW0j1iHTqIn2U9UCnH3CDImtgMLi0PBE/HQuMh
	 U8OEUERvOTCmeTNZTAuyWbTp0RCtAE+07C55UkOG62Jj07mhN1gu3Yd7x67fSIQEiaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gev8A+nj;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 080E7606A31A
	for <dm-devel@lists.linux.dev>; Wed,  9 Dec 2026 21:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 080E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gev8A+nj
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb6c7b6dbdso13926645e9.0
        for <dm-devel@lists.linux.dev>; Wed, 09 Dec 2026 13:05:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796850347; x=1797455147; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r22GRBj50jSZQmP1f3MmXGqUu2OGR7dTgHx3Pcgvf5A=;
        b=gev8A+njhSviineWdhYjJAtNPXta0oB/ZqzOKPFNWpwZvPmaZ/Na/djN0fgBnjaoeu
         uHK3fUKtj04gFy7YF3ROctTvry4/qiBguy/BZuvNLDec1qQtWtAgC3SWzGkuPWK3yKRr
         lYOIv41txRDrp2HNak4mFFZzlAQfbGtFz7zd8QYFycLOZJGCtO3nwoFPOp5C7dSLHbmo
         NgeIcVFum+MO/9Nj4wtAyGLThXjDHLf3/Ty1aLgfYaLyWhxRZAxWZRhHfZVm3t2UCQaP
         iip+5c9jaxrENLkBK3FAue3lyyVo9BGJN4tsYmpyaY5Gu05L3TQzCM0X+MV2U+ovQ+tA
         kXFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850347; x=1797455147;
        h=message-id:date:references:in-reply-to:cc:to:subject
         :content-transfer-encoding:content-type:mime-version:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r22GRBj50jSZQmP1f3MmXGqUu2OGR7dTgHx3Pcgvf5A=;
        b=WvqqVXQu+C6Dv9mHtiO+LXdROXZUG2QKz0ZKdtFP1+RFB/aKBG7G9ul6OHjaF5/Wy+
         6FTp6VTZ0NgTrjwb/T8KwIZ+GAmgQ7WscRj0S3TFyXbyQGlnRdrFJV43kKh+X+ExsFpV
         j+Q6u5v8H4jsMtkN26CxPgjPWo4zZ8XYfWqyPgBI94tdp/fEoIZlkHTxv4ij4ge6fi9c
         U+7Tz0wrfkEnxCk5n9hI5F8w5zNVbun74796tMw4zF80uQ9Gw/TWBj3xojKn37JI7ALg
         LugbGL0/rDOCKPPYAOKAq9qp6J1AUQU1eCy5z6At3orhcH/OVyl62i97OpGtUmYiylDx
         soiA==
X-Forwarded-Encrypted: i=1; AL+hErH8snADBZbXt8/rrRIMLLVY+xcKPs5rfJ9b7AtYCk3/YlR89DcqU0D8VG4EdlacJe9kZKdd2w59xA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+aJUzdCnFJVXtkUSnUHWu3GsRcW53X8IMEOU7ps/dUaHiOQYlm
	1tWljwsDN8JINEOo1IBD7G5hrt+V0SqmsnC6rhjkXAzaDt9tcz5YmiEx16ZKmUBl6cc=
X-Gm-Gg: AZFdTZfU0K+b20DIacWexABRZCxCzS2F2vBGff2r/cj2jCWWdMPNWTcPXEVngj9/kM7
	RmCff0tuQB71xkdYLOR+f5YhtvsB+78bU4EVnN5OOw/IP7LJQuGD0/bolxk1U5uptvdPIhw7KGk
	9VN+gFN6Q3D1KwhrMzye4Cs5j7cOPNzI4P358Fh29RCyRrBgER3i1tLPV78FuZomtgdencfgISr
	gKdzGxnulRs5wPnMx7nGO5FV7ZMxqjyX4eEHhN00F39sGsIK99c82w+emv7vvHbsJMfVbMVngHn
	zdNSJuICogx7qGhCzXLICQ4ypr0bjNPKFW+jCG7sH5tDZreeuRutS35SlrY2U0mDXq5aABs1cdn
	Sv46+F8H50keL4Wj/wn73xwuGuVTtpqRL6By/9FqdBMqfu/gv88dKbqwnuH8SgdSG43jI6qa6/v
	1RsBKy/yEtaRfBPtb7j5Cwu4ylkpLOi68OAOt8pRX1ur+80cyijAwGw5rcne6BYjnyZpDykiMQt
	ZIxAgaB573QafyY8WandSSmuT5LcRF3HYsDgEnc6LG/Nq5sN+em3UjAyLq3YjA2AccunAACp53s
	GKD/ZznQIMA35y+Kg5ddPtfjuKcE9s7pRe7gbb8GS+sUujChpEkvaWmAIcpc13va3VGFCkxQKW8
	eD1AuF018fOqn/ZS5XpM6mNgwv0r94gnNpq3nXuY=
X-Received: by 2002:a05:600c:a46:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bc0ed3d1e2mr74482685e9.23.1796850347270;
        Wed, 09 Dec 2026 13:05:47 -0800 (PST)
Received: from localhost (p200300de37172700e7f885d729fa4be7.dip0.t-ipconnect.de. [2003:de:3717:2700:e7f8:85d7:29fa:4be7])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc1a04102dsm11171735e9.7.2026.12.09.13.05.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 13:05:46 -0800 (PST)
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
Subject: Re: [PATCH v2 1/4] multipathd: make the wakeup and drain idle_fd
 code generic
To: Benjamin Marzinski <bmarzins@redhat.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>, 
 device-mapper development <dm-devel@lists.linux.dev>, 
 Martin Wilck <Martin.Wilck@suse.com>
In-Reply-To: <20261202045918.224384-2-bmarzins@redhat.com>
References: <20261202045918.224384-1-bmarzins@redhat.com>
 <20261202045918.224384-2-bmarzins@redhat.com>
Date: Wed, 09 Dec 2026 22:05:39 +0100
Message-Id: <179685033924.875024.11747413106329113168.b4-review@b4>
X-Mailer: b4 0.16.0

On Tue, 01 Dec 2026 23:59:15 -0500, Benjamin Marzinski <bmarzins@redhat.com> wrote:
> A future patch will add a new eventfd. Make the code to wake up
> and drain an eventfd generic, so it can be reused.

Reviewed-by: Martin Wilck <mwilck@suse.com>

-- 
Martin Wilck <mwilck@suse.com>
