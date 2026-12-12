Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797051371;
	b=u/3Lpvue89DGzdXJOHQAcaC5RPluLill9TRXsLmqnb4ZmjZTMDBPbjuST56PA7G/YoYv
	 MPdqtELwLOQp5uFbFwaeoEZ/U0kx+Phe4laUfRvSeUzkiwplkUn3TSvQQW+oqeFxrLVKQ
	 wUeCsDljtvzbK3/6M2ONb+bPpan6uYg0GknnNZw6daLHaDrGHTnPq/hqxT1X8wtQj+GnY
	 yTZEb6KoArtaJPCyT0KTzxjEw358P57DcqqzeeEar+1MAWXamfhST+F+R3WLlZxaT1zrO
	 y/+/jMIEHM06nPerSGADuS+RqSuelWuaouGcKSQrj8Q3XvdZIP6PnU1PIrJ8A2kizCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797051371;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:In-Reply-To:
	 X-Scanned-By:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=W9CwypRhiIe2qx62UPTit5nYLrtAqiWbOc0Z6z6q+wk=;
	b=kQR3dul9wGvsY1Lr2XGKKY7ytpArNEPksz+rGvj8CP7ae1v+KznYMXsBDcpROO84fYMy
	 yy5QGCxPNtj+jOtHbp7usLeAMsF7XEhISwo4n+JQikfYNBGSezgOsK5VAZzrzIOXw/g1e
	 AE4xQUO6YzWh4cdV2Fp18Zh4qgmIB2C4iCkWopq85BUm3kvWRA380Y3HS+N9gczITA9h/
	 jOmCw8ZPUGZi9r0FvjYJrrAwazmfqQxdMGlF5c1F++v/FRpO5LWAY4SgnC9tdFUN/aJXS
	 gmRBsskxgqjE0DRbs5jrN6xIUFJ2Nv0UiLYW1bV3qZRQYla8uvteWa/4e4UWxy5qFLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aYiNquIj;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B816606A31A
	for <dm-devel@lists.linux.dev>; Sat, 12 Dec 2026 04:56:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B816606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aYiNquIj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797051370;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=W9CwypRhiIe2qx62UPTit5nYLrtAqiWbOc0Z6z6q+wk=;
	b=aYiNquIjAqAA7zM6LD9qZdWQ/yrC1aL0vmFy2FQwFfqAfxw6+WPn2tWzYlKe5aZCfZnHRf
	mSdudDNFUAJ4foXD8chcMk9nUWEG+NuDSXJDasuNYt+i4MaBSC+q6xnWyezZTkahY9Y7z9
	RLYp+Tjlif4hfkrAKcgOgLURb+fyj6k=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-614-DdaxBhgBOaWE6EmCZ3oOvQ-1; Sat,
 12 Dec 2026 04:56:06 +0000
X-MC-Unique: DdaxBhgBOaWE6EmCZ3oOvQ-1
X-Mimecast-MFC-AGG-ID: DdaxBhgBOaWE6EmCZ3oOvQ_1797051365
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id DE5DC19560AA;
	Sat, 12 Dec 2026 04:56:04 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (bmarzins-01.fast.eng.rdu2.dc.redhat.com [10.6.23.12])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 84C04195608B;
	Sat, 12 Dec 2026 04:56:04 +0000 (UTC)
Received: from bmarzins-01.fast.eng.rdu2.dc.redhat.com (localhost [127.0.0.1])
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.17.1) with ESMTPS id 6BC4u3jW3485821
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 23:56:03 -0500
Received: (from bmarzins@localhost)
	by bmarzins-01.fast.eng.rdu2.dc.redhat.com (8.18.1/8.18.1/Submit) id 6BC4u3Vl3485806;
	Fri, 11 Dec 2026 23:56:03 -0500
Date: Fri, 11 Dec 2026 23:56:03 -0500
From: Benjamin Marzinski <bmarzins@redhat.com>
To: Martin Wilck <martin.wilck@suse.com>
Cc: Christophe Varoqui <christophe.varoqui@opensvc.com>,
        dm-devel@lists.linux.dev, Martin Wilck <mwilck@suse.com>
Subject: Re: [PATCH v4 5/5] libmultipath: maybe_unmangle_wwid(): unmangle
 repeatedly
Message-ID: <axzT4way8-o3h9Dz@redhat.com>
References: <20261210225456.142668-1-mwilck@suse.com>
 <20261210225456.142668-6-mwilck@suse.com>
X-Mailing-List: dm-devel@lists.linux.dev
List-Id: <dm-devel.lists.linux.dev>
List-Post: <mailto:dm-devel@lists.linux.dev>
List-Help: <mailto:dm-devel+help@lists.linux.dev>
List-Subscribe: <mailto:dm-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:dm-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:dm-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261210225456.142668-6-mwilck@suse.com>
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: STiMCOM4jcxyEJJ0XIe9O06DwIx1Hmc9NMji5-sen_s_1797051365
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 11:54:55PM +0100, Martin Wilck wrote:
> libdm unmangles UUIDs when reading them from the kernel, and rejects
> UUIDs containing "\x5cx". Leaving \xHH sequences in the WWID thus causes
> mismatches between map and path WWIDs, or map creation failures.
> Unmangle until no \xHH sequences are left. Every pass shortens the
> string, so this terminates.
> 
> With this change, all test cases in wwid-unmangle.c pass.
> 
> Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
> Signed-off-by: Martin Wilck <mwilck@suse.com>
> ---
>  libmultipath/discovery.c | 38 ++++++++++++++++++++++++++++++++++++++
>  tests/wwid-unmangle.c    | 25 ++++++++++---------------
>  2 files changed, 48 insertions(+), 15 deletions(-)
> 
> diff --git a/libmultipath/discovery.c b/libmultipath/discovery.c
> index 2d6e6c5..7aaf766 100644
> --- a/libmultipath/discovery.c
> +++ b/libmultipath/discovery.c
> @@ -81,6 +81,30 @@ static char unmangled_char(int c)
>  	return (c & 0x80) || isprint(c) ? c : '_';
>  }
>  
> +/*
> + * Decode all valid \xHH sequences in s, in place.
> + * Returns the number of decoded sequences.
> + */
> +static int unmangle_in_place(char *s)
> +{
> +	const char *src, *end = s + strlen(s);
> +	char *dst;
> +	int c, n = 0;
> +
> +	for (src = dst = s; *src; src++, dst++) {
> +		c = parse_mangle_seq(src, end);
> +		if (c == -1) {
> +			*dst = *src;
> +			continue;
> +		}
> +		*dst = unmangled_char(c);
> +		src += 3;
> +		n++;
> +	}
> +	*dst = '\0';
> +	return n;
> +}
> +
>  size_t maybe_unmangle_wwid(char new_wwid[WWID_SIZE], const char *wwid)
>  {
>  	char buf[WWID_SIZE], *dst;
> @@ -153,6 +177,20 @@ repeat:
>  	}
>  
>  	*dst = '\0';
> +
> +	/*
> +	 * The WWID may have been mangled more than once, e.g. if the device's
> +	 * WWID contained a \xHH sequence, which sg_inq mangles to \x5cxHH.
> +	 * Such sequences must be strictly avoided in WWIDs used by multipathd,
> +	 * because libdm mangling/unmangling will modify them, and because
> +	 * libdm rejects "\x5cx" right away. Therefore unmangle until no \xHH
> +	 * sequences are left. This terminates, because every pass shortens
> +	 * the string by at least 3 characters.
> +	 */
> +	if (!bad && !invalid && mangled)
> +		while (unmangle_in_place(buf) > 0)
> +			;
> +

If we do this, do we need to worry about this check above this, where we
retry to deal with a wwid with invalid and mangled characters? Won't all the
mangled characters be taken care of?

-Ben

>  	/*
>  	 * 1. If we found an invalid character, it can't be mangled by udev,
>  	 *    use original WWID.
> diff --git a/tests/wwid-unmangle.c b/tests/wwid-unmangle.c
> index da4b4c9..1ba3fd5 100644
> --- a/tests/wwid-unmangle.c
> +++ b/tests/wwid-unmangle.c
> @@ -255,8 +255,6 @@ static void test_wwid_unmangle_05(void **state)
>  	const char *const expected = "wwid with mangled space";
>  	size_t res;
>  
> -	skip();
> -
>  	will_return_int(__wrap_check_wwids_file, 1);
>  	will_return_int(__wrap_check_wwids_file, 1);
>  	res = maybe_unmangle_wwid(wwid_buf, wwid);
> @@ -272,8 +270,6 @@ static void test_wwid_unmangle_06(void **state)
>  	const char *const expected = "wwid with\\mangled backslash";
>  	size_t res;
>  
> -	skip();
> -
>  	will_return_int(__wrap_check_wwids_file, 1);
>  	will_return_int(__wrap_check_wwids_file, 1);
>  	res = maybe_unmangle_wwid(wwid_buf, wwid);
> @@ -767,7 +763,7 @@ static void test_mangle_hex_01(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x3bY", "X;Y" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* \xHH sequences encoding a UTF-8 character */
> @@ -781,7 +777,7 @@ static void test_mangle_hex_02(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\xe2\\x86\\x92Y", "X→Y" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* \xHH sequence encoding an unprintable character */
> @@ -795,7 +791,7 @@ static void test_mangle_hex_03(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x09Y", "X_Y" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* \xHH sequence that has been mangled several times */
> @@ -809,8 +805,7 @@ static void test_mangle_hex_04(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x5cx5cx3bY", "X;Y" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(NO_MANGLE) | SKIP(SG_INQ_MANGLE) |
> -				    SKIP(SCSI_ID_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* illegal ASCII and UTF-8 characters */
> @@ -838,7 +833,7 @@ static void test_mangle_combo_02(void **state)
>  			[SCSI_ID_MANGLE] = { "X_Y\\x3bZ", "X_Y;Z" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* illegal ASCII character after \xHH sequence */
> @@ -852,7 +847,7 @@ static void test_mangle_combo_03(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x3bY_Z", "X;Y_Z" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* UTF-8 character before \xHH sequence */
> @@ -866,7 +861,7 @@ static void test_mangle_combo_04(void **state)
>  			[SCSI_ID_MANGLE] = { "X→Y\\x3bZ", "X→Y;Z" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* UTF-8 character after \xHH sequence */
> @@ -880,7 +875,7 @@ static void test_mangle_combo_05(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x3bY→Z", "X;Y→Z" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* illegal ASCII, UTF-8 character, and \xHH sequence */
> @@ -894,7 +889,7 @@ static void test_mangle_combo_06(void **state)
>  			[SCSI_ID_MANGLE] = { "X→Y_Z\\x3b", "X→Y_Z;" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  /* \xHH sequence, UTF-8 character, and illegal ASCII */
> @@ -908,7 +903,7 @@ static void test_mangle_combo_07(void **state)
>  			[SCSI_ID_MANGLE] = { "X\\x3bY→Z_", "X;Y→Z_" },
>  		}
>  	};
> -	run_mangle_test(&t, SKIP(SG_INQ_MANGLE));
> +	run_mangle_test(&t, 0);
>  }
>  
>  static int test_wwid_mangle_unmangle(void)
> -- 
> 2.56.1
> 

