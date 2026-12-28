Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483368;
	b=nW7+DV8D9k7MjPiCJ3Hm4UOEisAO6fuMPkSiRYLJ2gUaL98RhYNZ3vzJGWHCc99Mf9aI
	 BIQbyddwm8JbO+p7moFjOULWt0qKHmxTVskNzd8qzoaVVjzlGsjlnw35XUor+bw0bh3W7
	 lFRu1rX6irySbQi7/xxKbelKXVQ/5g+ssnGrBLUExlob8v7IxwqPug0pRQLowWuPV7DT5
	 wBkfNSYNT9KGeOoH5fi7t07VeE2pchoRW1i/JzbF6yUaoCiyXRvPelgQQ0PXSsZPQKpbi
	 pnZ56ni47yqgEG4b+VyCcRKi56Gz/JQCZINAa6joSsYE5xKX3ynsz8KysPnU9sqv68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
	b=T7hNW79k2TgwDNdUfNOaUwdgG4r8MHcLDM/D0Ry/2gT9gWtj5XocLHzUTujU1fpTBgR+
	 laPNu5t5JwBJJgn6zJsJQ6UQnYTvFhnryzrHIReRKT50Abni+TmvmA0L1e4JO5D1BwySb
	 a4VQA4oNNkkLAqnBWN4FzvRIKXSHQL9pOqv6Rtly0E4H1ufe3mo85RlOVtwORu8q1TqzC
	 f8P4gL7cuRwCGlxCtBVfKk+eYPkNUNEyJmaO5VuE91xfd83hj6OwUpL4YF+GpPTXSUqlr
	 zEuzV7n/hiNiFUE1V8TrraqdSoplzdZnH5ux0xPxfR1PDXGMvYTqfNg0rM47ClZYmrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW8KYC4P;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F59606A31F
	for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 18:42:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IW8KYC4P
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so3388635f8f.1
        for <dm-devel@lists.linux.dev>; Mon, 28 Dec 2026 10:42:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798483366; x=1799088166; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
        b=IW8KYC4PQf8xdYUm+2nJbRLRNEITCkHKZ2yf6gjBLT+dWxYh9MmuYvaaFupr8cXzA0
         lNZy3UpHGLkWKcLcPw64RX0R43b+eO9klnKv7nMdQxLiKcrZsa5wBJbbCJ8hJ+Qc/6y5
         edzNgUzZqXAUaXlZpEkm620ywZNMa0ceyC0QQjrwbOzwp7KYPH5nsN41YWu1O8Lg7UL5
         BMTPbvd+mR8AIjgzmfHbHG/A0JynsBmQxTLdS0vdXnr4hHUFI9vp2natAO1UI25hfwo8
         OdUIfNWvq0GrEEVYO5EN3DtxQnc2x4/fc70tYoFOJfUc+dt391UTDbCkYG+EcKhmkIma
         GkHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798483366; x=1799088166;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dcGej3uXjrNIwsFOhAsDdpWSnPTWB7T4J7H+ayw1Nk=;
        b=tAeSn2G0O4dfrikDsSv+Ctyn+Ul+5MPlH+j+rJ1z5Lq0RsNBEyjrZsZ+wvQN032zxv
         4wm9X8Drit7/Rr34S+6egvDPenfq7+FuY+q/Wo34BtiLj6ZoDmROR5xv4AEIuxfsEHme
         NaoAeyIHfsrl/GyueIViadZzdLWJnyft4oKHZrI0huF5MuEGizYzUa8xB8SfXFjSoyDJ
         xL0l1aIt4hDaMA/QoCJurB/A/7u2Xzzr0vjybRbU+/fTGxQqotKGc16wsAuz0xEqEjaw
         WxqTC2RZyr04ullSRUNGEHjT3h+XUTn/69lxd3QobnU/kLAPOZR6lOMCLgMCOfGVmYeu
         zNaQ==
X-Forwarded-Encrypted: i=1; AL+hErHVjvSkQZveSTC8ijlXJpRqVLPpyqW6HWUOAsecvvtiaaqjh314S8d6dw1jCHS2reSltTKaZbZ5Hw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHyKcZ5E4zLXdfytR89PaXvNHdj21bLBaLrw9O3ogK0V8WnEwtD
	CjWay1968QMO5TDzP6Jh/q0ImTX6CbxZLDkHFLaGE0B7GCt9XpKBMQwx
X-Gm-Gg: AZFdTZflM8uZlPa4IIzJIE2UYeUz2niertGe1sx2kJdnzml3vwiTWGzGc4Z/AItv3wM
	Vy4zKBnZ/tMFkVk0ZdfDCYHwM7kUkbJzDDwM5DMtz2rBK4U+s3krKtiynGmdkWzy9nReuAVIQtH
	vIHMuVovfuj8O2adLQfU+T8ANb4RLAdVKcXXO3Ug549t1HhkSMiOQ1u359CFQa2A1whjUEU4gnC
	YB3Uy5I+HIVE8n2+XK57YLzpNtZY6CILXW+8e26Mze96GeXGUawCCze+BU+SlpsGZCF56DqjSDG
	Aw2/yzcEb2gkvZrc/Cq15s62cZ9PcZqwwT7P6hScNXFsE9R52h+OwCFzTcts2y0Vn27R7a3TfcG
	OmTB9j4JP1/Np1Mu/pWyCajQR7Msx9X3A3Qms/S7L5KvRpViuMv6+2EDx6GNJKZN6TjKTV92j0a
	xKqROuqO9rF9DPqLuvBK8ctliFNd6mzJCK1BErp4Ag0nI58v247wuzIZvsk31CaCKAzrgbmPjkJ
	a1RtuJztRTPoO/V5Fp0eHourh7VwzZrjtwLILV+ZX61cv/7cDSo466F+bT+GBndtQjhQI+HEtEn
	kyuwAEHD7SnfUfXT+nfSPCqGnCEM0FCJ3DP5T1Bp+XfrAiocz6LLDLLW
X-Received: by 2002:a05:6000:609:b0:4f1:68e0:a469 with SMTP id ffacd0b85a97d-4f168e0a58dmr8208696f8f.48.1798483365947;
        Mon, 28 Dec 2026 10:42:45 -0800 (PST)
Received: from [192.168.8.101] ([109.183.19.123])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef8425c812sm53947261f8f.24.2026.12.28.10.42.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 10:42:45 -0800 (PST)
Message-ID: <05af0ce5-395c-4b14-be3d-25ecab54400b@gmail.com>
Date: Mon, 28 Dec 2026 19:42:44 +0100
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
Subject: Re: [PATCH] dm-crypt: fix sleep in atomic context with eboiv and
 elephant
To: Laveesh Bansal <laveeshb@laveeshbansal.com>,
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>,
 Mikulas Patocka <mpatocka@redhat.com>,
 Benjamin Marzinski <bmarzins@redhat.com>
Cc: Ignat Korchagin <ignat@linux.win>, Eric Biggers <ebiggers@kernel.org>,
 Yu Junzhe <junzheyu1@gmail.com>, dm-devel@lists.linux.dev,
 linux-kernel@vger.kernel.org
References: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
Content-Language: en-US
From: Milan Broz <gmazyland@gmail.com>
In-Reply-To: <20261227070123.46943-1-laveeshb@laveeshbansal.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/27/26 8:01 AM, Laveesh Bansal wrote:
> Reading from an eboiv or elephant device with no_read_workqueue triggers
> "sleeping function called from invalid context" and can panic with an
> asynchronous cipher. With the flag, reads are decrypted in atomic context.
> The IV generator cannot run there as it allocates with GFP_NOIO and waits
> for its cipher.

Running IV generator through async API was never optimal.
It is one block, it should be always synchronous...

> With cbc(aes) the IV is one AES block. Use the AES library to make it for
> reads and writes since the library does not sleep. With other ciphers
> decrypt reads in the workqueue.

Elephant and eboiv were intended to provide compatibility with AES-CBC BitLocker.
No other mode than CBC (and perhaps even no other cipher than AES) should be used with it.

I think we can limit it to this if needed.

...

> diff --git a/drivers/md/dm-crypt.c b/drivers/md/dm-crypt.c
> index 010a720208031..539b18555e7b2 100644
> --- a/drivers/md/dm-crypt.c
> +++ b/drivers/md/dm-crypt.c
> @@ -180,6 +180,7 @@ struct crypt_config {
>   		struct iv_tcw_private tcw;
>   		struct iv_elephant_private elephant;
>   	} iv_gen_private;
> +	struct aes_enckey *eboiv_key;

This is private for IV, it should not be here in the global context.

>   	u64 iv_offset;
>   	unsigned int iv_size;
>   	unsigned int sector_size;
> @@ -321,6 +322,11 @@ static struct crypto_aead *any_tfm_aead(struct crypt_config *cc)
>   	return cc->cipher_tfm.tfms_aead[0];
>   }


Milan

