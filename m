Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111746;
	b=Au8k9yTqFJu5041jZTyl1qUFQknmT408enSKRQxchrX36Dsg6e6lrbt4KNHLdqlry806
	 TjgM9T4db3+chx485921HyWlIq5EiBn9sdVTyQKNKOYt9Ck+SvUQ3YVGPaG0OoTJQx8QT
	 zHSYNUgHT2S9LzOCI8vNBDMJQBH5Knf5y3fQDF7BZo7SIID22F9CpUpoYu0YCPmYIZGVp
	 K8lSk1bMTxgzfSuqMpC3Mj+ZJC1W/2yt++g04g0uVHXc9V4+H3OmrGTKddo6tVTXq6ewQ
	 LK31Brtepvh63beE3dBx3Jsn5DGMX+PdbjsmgBPIQz1Yi1kdkCsca/uyaFSQqOwynQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
	b=TKNwxaZDbn5CTpYysgfjDcL4I/T5ijXLZmMLRQU2zltsH7meWyk9K+/PXQWsD1LViHZ3
	 pggz4TDdfEm3CwMWniq26hsHq8WR98fiDwPFYv6Da3GQRekf8Jcff/ZFea4qfPCsT4x3E
	 eEjQVDiIPBggWQdxSDsoryLOirnGxW/0iCxIQUC53Dik4puacRCZ8zxB1FVZB8WZySDLX
	 +whH5OEDrfN1KdTsUJF1yiZLyFGztk3jAgqZ/jTYCo9y8IDyRuA0BGYPmyW23b7WBkv/D
	 +SWHH5dfVYs+13Z8+rtD5LGyDoRVPBCFYb45caikzz4dtJxB/yEPbQzynBCnawUZacA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLMTVx3v;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD10C606A31F
	for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD10C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PLMTVx3v
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so25660465e9.1
        for <dm-devel@lists.linux.dev>; Thu, 24 Dec 2026 03:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111744; x=1798716544; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=PLMTVx3vEVd4FuyhZ0diQW2yOGB7PGTCILoHkiJWgXGnTbdVqEVCnaFzdPQU95fmpF
         Ga2xvMvwxkRmfYQsRfNEvPsSxIaow3iQXic0ir9dUGvcSUSfa1yUGx8/6PopmMvtXvUh
         kMzYt2V6E+2sTyy6qnS4MJwnE5OnxoQ2ibgu9iC3BhW6g9NBoegYIT71Wix/aiylst0d
         8MV8WD3p6Uwb+02DXGGptV7SLMtsfW84Pmn/M5aXfeSayjF4bFx/Bqxo73HdlkvPqvX7
         ejmFQkhvqhTHiO8IxB/fEsnn840Td0vrHHn3XGxVT1uwEU6HulGuqhofc8C0XR6JT+cs
         1Z7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111744; x=1798716544;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S06whaBBuHRZt5nW1qZ4+5Zkf+l/Gh7i6fjWDiS3uQE=;
        b=GOFR9ffLzDw7k9hLJFF34UZ+lbNEf2yS1FmeY55ErZTfUvATJvyVqzRpzThSSeN3Fj
         RWVjO2r9fYzT+E6CJhZ9zZj3KlBET1qvMlz6mfiL8Yt7Q+xv3mw9OoCuy05iDZm+2WHe
         pJc8xGafO7ukcE3jsGTQ51LZ0GNXGuolGsjaex9l4DJoIz8cY2k/aHIw0I7z67hcEEdY
         ORR3IJNI1XwlyJGlbms7ouQ/igsDXc8tFM9iejeOFJTi/v5ygZhe4Xq3mgKA6WX7x490
         0H2/4h5/ssXItPd0EbEjhKoCwZ7Ift0FYy0lih5cX3hCxOAR8yPx7pnZD5zYsrqIZdt8
         3Jlw==
X-Forwarded-Encrypted: i=1; AL+hErH7UAiiyqdl3omAvm7XxYQ+aTzqHWS5aZ13VAb/PKm95eD2YH79SvUP2Sd+cJc+3ITQ39y/ffkBKg==@lists.linux.dev
X-Gm-Message-State: AB4q+uElYNB42wY7wsxJZfUvtmaMBBb3pml4HVteq1eAAiGNPsv2R3O9
	icVBsNmsXElzR1XILf3PgJ/SKjRIswtkZsFBkxzf9dhfj75FHhKgJFn7qDih4cWUk8U=
X-Gm-Gg: AZFdTZeGTxTOKW2aDCkDS9dN/8n5QGEVQHnNjRRcYUB1JikLKoxHRJ8IrG9xHDxF7IP
	FmguTKIcJ7DC6ebcLFU1IW/VZGV/VJesBEdKyQdmUrQMoSqBUgIntm3RtsM9pLAgbR2Xj/3oad/
	GpB31/MOI5l4RwWBulkIJpvngkpoZ6mgWR9IWqM5Tya+2JvLlvJN6+e3JZmaASLG1hLJs0nfdNU
	/+Vk0qiymaVIOmWkzr8zsA3Rb/2EmsokRh1yy9mF/J+woaP5r4zAZUKgZklZmhkJWokmixqzu7S
	M3Rf1j5Ej3KtE8JkN0CoOAA2jXK5Fc+fW+8HiSse0VqqKWxb1j41zSe89a/sBgweIYIx1PGVP9X
	6BGcwq7vyt2c9tAWGa5CuzheZw3M2HidSZJsJsGMoqcHxBVmWT+LVlkaM1sdbUxF/0a3P23ImgN
	z37+jtA5ztoeOz/KE32wOQx8/8NIH9RQUKwi1tAgTL4H291Q7K2CSxgGkdeQ/68jRtLjD2Q+eg3
	0nMTQBKICjMpSSir/VGR/grOACzraik/SvoPq1vPdADZqhN+w1todI077hw/+aGpQLcoPJBXEqK
	7MMmftTz3ZjdzNZ4dDY3Yog0v2FvzNQBzSvvg2+VrTAfhLvNgIhRrE9jthsqo9HgIoD/6Y+mMjE
	=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr146224185e9.33.1798111744168;
        Thu, 24 Dec 2026 03:29:04 -0800 (PST)
Received: from [192.168.2.14] (85-70-151-113.rcd.o2.cz. [85.70.151.113])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm29588170f8f.27.2026.12.24.03.29.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 03:29:03 -0800 (PST)
Message-ID: <a81845a6-a0ab-404e-ba7c-e8c317edfcb8@gmail.com>
Date: Thu, 24 Dec 2026 12:29:02 +0100
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/5] crypto: Remove the obsolete block ciphers
To: Eric Biggers <ebiggers@kernel.org>,
 Laveesh Bansal <laveeshb@laveeshbansal.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>, linux-crypto@vger.kernel.org,
 Ard Biesheuvel <ardb@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 dm-devel@lists.linux.dev, linux-kernel@vger.kernel.org
References: <cover.1798010647.git.laveeshb@laveeshbansal.com>
 <20261223205249.GH6642@quark>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20261223205249.GH6642@quark>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/23/26 9:52 PM, Eric Biggers wrote:

...
>> Laveesh Bansal (5):
>>    crypto: anubis - Remove the Anubis cipher
>>    crypto: khazad - Remove the Khazad cipher
>>    crypto: seed - Remove the SEED cipher
>>    crypto: tea - Remove the TEA, XTEA and XETA ciphers
>>    crypto: Kconfig - Remove CRYPTO_USER_API_ENABLE_OBSOLETE

...

> Anyway, besides those nits this looks good unless the dm-crypt or
> cryptsetup folks have concerns.

For cryptsetup, I think these can be removed.

It would be nice if we kept the possibility of compiling an out-of-tree
cipher module (and I know it is possible today) if anyone needs it for some
special applications (or experiments).
But for mainline, remove it (if there is no other internal kernel user).

Milan

